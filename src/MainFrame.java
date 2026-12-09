
import javax.swing.*;
import javax.swing.border.EmptyBorder;
import javax.swing.table.DefaultTableModel;
import java.awt.*;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.time.format.ResolverStyle;
import java.util.List;
import java.util.regex.Pattern;

public class MainFrame extends JFrame {

    // 화면 색상
    private static final Color BACKGROUND = new Color(240, 242, 245);
    private static final Color PRIMARY = new Color(38, 55, 75);

    // 입력 형식 검증 패턴
    private static final DateTimeFormatter STRICT_DATE_FORMAT =
            DateTimeFormatter.ofPattern("uu/MM/dd")
                    .withResolverStyle(ResolverStyle.STRICT);

    private static final DateTimeFormatter DISPLAY_DATE_FORMAT =
            DateTimeFormatter.ofPattern("yy/MM/dd");

    // 조리개값: 소수 첫째 자리까지
    private static final Pattern APERTURE_PATTERN =
            Pattern.compile("^\\d{1,2}(\\.\\d)?$");

    // 셔터스피드: 분수형 (예: 1/250)
    private static final Pattern SHUTTER_FRACTION_PATTERN =
            Pattern.compile("^1/([1-9]\\d{0,3})$");

    // 셔터스피드: 초 단위 (예: 0.5, 1, 2, 30)
    private static final Pattern SHUTTER_SECONDS_PATTERN =
            Pattern.compile("^(?:0?\\.\\d{1,3}|(?:[1-9]|[12]\\d|30)(?:\\.\\d{1,3})?)$");

    // 상단 검색 조건
    private final JComboBox<String> regionBox = new JComboBox<>();
    private final JComboBox<String> typeBox = new JComboBox<>();
    private final JComboBox<String> feeBox = new JComboBox<>();

    // 상단 제어 버튼
    private final JButton reconnectButton = new JButton("DB 재연결");
    private final JButton searchButton = new JButton("조건 검색");
    private final JButton resetButton = new JButton("초기화");
    private final JButton syncButton = new JButton("통계 일괄 갱신");

    // 사진 정보 탭 검색 컴포넌트
    private final JComboBox<String> photoFilterBox = new JComboBox<>(
            new String[]{"전체", "사진ID", "사용자ID", "장소ID", "카메라ID", "렌즈ID"}
    );

    private final JTextField photoKeywordField = new JTextField(16);
    private final JButton photoSearchButton = new JButton("사진 검색");
    private final JButton photoRefreshButton = new JButton("전체 새로고침");

    // 사진 정보 입력 컴포넌트
    private final JTextField photoIdField = new JTextField();

    private final JComboBox<String> userIdBox = new JComboBox<>();
    private final JComboBox<String> locationIdBox = new JComboBox<>();
    private final JComboBox<String> cameraIdBox = new JComboBox<>();
    private final JComboBox<String> lensIdBox = new JComboBox<>();

    private final JTextField dateField = new JTextField();
    private final JTextField isoField = new JTextField();
    private final JTextField apertureField = new JTextField();
    private final JTextField shutterField = new JTextField();

    // 하단 제어 버튼
    private final JButton clearButton = new JButton("입력 초기화");
    private final JButton insertButton = new JButton("사진 등록");
    private final JButton deleteButton = new JButton("사진 삭제");

    // 상태 표시
    private final JLabel statusLabel = new JLabel("DB 연결 확인 중");
    private final JLabel countLabel = new JLabel("조회 결과: 0건");
    private final JLabel photoCountLabel = new JLabel("조회 결과: 0건");

    // 촬영장소 조회 결과 테이블
    private final DefaultTableModel tableModel =
            new DefaultTableModel(
                    new String[]{
                            "장소ID", "장소명", "지역",
                            "촬영유형", "실내외여부",
                            "이용요금", "촬영횟수"
                    }, 0
            ) {
                @Override
                public boolean isCellEditable(int row, int column) {
                    return false;
                }

                @Override
                public Class<?> getColumnClass(int columnIndex) {
                    return columnIndex == 6
                            ? Integer.class
                            : String.class;
                }
            };

    private final JTable table = new JTable(tableModel);

    // 사진 조회 결과 테이블
    private final DefaultTableModel photoTableModel =
            new DefaultTableModel(
                    new String[]{
                            "사진ID", "사용자ID", "장소ID",
                            "카메라ID", "렌즈ID", "촬영일시",
                            "ISO", "조리개값", "셔터스피드"
                    }, 0
            ) {
                @Override
                public boolean isCellEditable(int row, int column) {
                    return false;
                }

                @Override
                public Class<?> getColumnClass(int columnIndex) {
                    if (columnIndex == 6) {
                        return Integer.class;
                    }

                    if (columnIndex == 7) {
                        return Double.class;
                    }

                    return String.class;
                }
            };

    private final JTable photoTable = new JTable(photoTableModel);

    private final JTabbedPane tabbedPane = new JTabbedPane();

    public MainFrame() {

        setTitle("사진 촬영 장소 및 촬영 정보 관리 프로그램");
        setSize(1100, 780);
        setMinimumSize(new Dimension(950, 660));
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setLocationRelativeTo(null);

        JPanel root = new JPanel(new BorderLayout(0, 12));
        root.setBackground(BACKGROUND);
        root.setBorder(new EmptyBorder(0, 0, 12, 0));

        root.add(createHeader(), BorderLayout.NORTH);

        JPanel content = new JPanel(new BorderLayout(0, 12));
        content.setOpaque(false);
        content.setBorder(new EmptyBorder(0, 15, 0, 15));

        tabbedPane.addTab("촬영 장소 조회", createTablePanel());
        tabbedPane.addTab("사진 정보 조회", createPhotoTablePanel());

        content.add(createSearchPanel(), BorderLayout.NORTH);
        content.add(tabbedPane, BorderLayout.CENTER);
        content.add(createInputPanel(), BorderLayout.SOUTH);

        root.add(content, BorderLayout.CENTER);

        setContentPane(root);

        initializeData();
    }

    // 상단 제목 및 DB 연결 상태 영역
    private JPanel createHeader() {

        JPanel panel = new JPanel(new BorderLayout());
        panel.setBackground(PRIMARY);
        panel.setBorder(new EmptyBorder(18, 22, 18, 22));

        JLabel title = new JLabel("사진 촬영 정보 관리");
        title.setFont(new Font("맑은 고딕", Font.BOLD, 24));
        title.setForeground(Color.WHITE);

        JLabel subtitle = new JLabel(
                "Photo Location & Shooting Information Manager"
        );
        subtitle.setForeground(new Color(190, 205, 220));

        JPanel titles = new JPanel();
        titles.setLayout(new BoxLayout(titles, BoxLayout.Y_AXIS));
        titles.setOpaque(false);

        titles.add(title);
        titles.add(Box.createVerticalStrut(5));
        titles.add(subtitle);

        statusLabel.setForeground(Color.WHITE);

        reconnectButton.setFocusable(false);
        reconnectButton.addActionListener(e -> initializeData());

        JPanel statusPanel = new JPanel(
                new FlowLayout(FlowLayout.RIGHT, 10, 0)
        );
        statusPanel.setOpaque(false);

        statusPanel.add(statusLabel);
        statusPanel.add(reconnectButton);

        panel.add(titles, BorderLayout.WEST);
        panel.add(statusPanel, BorderLayout.EAST);

        return panel;
    }

    // 촬영 장소 검색 영역
    private JPanel createSearchPanel() {

        JPanel panel = createSection("촬영 장소 검색");
        panel.setLayout(new BorderLayout(12, 8));

        JPanel filters = new JPanel(new GridLayout(1, 3, 12, 0));
        filters.setOpaque(false);

        filters.add(createField("지역", regionBox));
        filters.add(createField("촬영유형", typeBox));
        filters.add(createField("이용요금", feeBox));

        JPanel buttons = new JPanel(
                new FlowLayout(FlowLayout.RIGHT)
        );
        buttons.setOpaque(false);

        buttons.add(searchButton);
        buttons.add(resetButton);
        buttons.add(syncButton);

        panel.add(filters, BorderLayout.CENTER);
        panel.add(buttons, BorderLayout.SOUTH);

        searchButton.addActionListener(e -> {
            refreshTable();
            tabbedPane.setSelectedIndex(0);
        });

        resetButton.addActionListener(e -> {
            regionBox.setSelectedItem("전체");
            typeBox.setSelectedItem("전체");
            feeBox.setSelectedItem("전체");

            refreshTable();
            tabbedPane.setSelectedIndex(0);
        });

        // 저장 프로시저 호출 및 조회 결과 갱신
        syncButton.addActionListener(e -> {

            try {
                DBManager.syncPhotoCount();

                refreshTable();
                tabbedPane.setSelectedIndex(0);

                JOptionPane.showMessageDialog(
                        this,
                        "촬영횟수 일괄 갱신이 완료되었습니다."
                );

            } catch (SQLException ex) {
                showError(ex);
            }
        });

        return panel;
    }

    // 촬영 장소 조회 결과 영역
    private JPanel createTablePanel() {

        JPanel panel = createSection("촬영 장소 조회 결과");
        panel.setLayout(new BorderLayout(0, 8));

        table.setRowHeight(28);
        table.setFillsViewportHeight(true);

        table.setSelectionMode(
                ListSelectionModel.SINGLE_SELECTION
        );

        table.setAutoCreateRowSorter(true);

        table.getTableHeader().setReorderingAllowed(false);
        table.getColumnModel().getColumn(1).setPreferredWidth(230);

        panel.add(new JScrollPane(table), BorderLayout.CENTER);
        panel.add(countLabel, BorderLayout.SOUTH);

        // 선택한 장소ID를 사진 등록 영역에 자동 입력
        table.getSelectionModel().addListSelectionListener(e -> {

            if (!e.getValueIsAdjusting()
                    && table.getSelectedRow() >= 0) {

                int row = table.convertRowIndexToModel(
                        table.getSelectedRow()
                );

                setComboText(
                        locationIdBox,
                        tableModel.getValueAt(row, 0).toString()
                );
            }
        });

        return panel;
    }

    // 사진 정보 조회 결과 및 필터 검색 영역
    private JPanel createPhotoTablePanel() {

        JPanel panel = createSection("사진 정보 조회 결과");
        panel.setLayout(new BorderLayout(0, 8));

        JPanel filterBar = new JPanel(
                new FlowLayout(FlowLayout.LEFT, 8, 0)
        );
        filterBar.setOpaque(false);

        photoKeywordField.setToolTipText(
                "검색할 ID 또는 일부 문자열 입력 (예: LOC001, U001)"
        );

        filterBar.add(new JLabel("검색 기준:"));
        filterBar.add(photoFilterBox);
        filterBar.add(photoKeywordField);
        filterBar.add(photoSearchButton);
        filterBar.add(photoRefreshButton);

        photoSearchButton.addActionListener(e -> refreshPhotoTable());

        photoKeywordField.addActionListener(e -> refreshPhotoTable());

        photoRefreshButton.addActionListener(e -> {

            photoFilterBox.setSelectedItem("전체");
            photoKeywordField.setText("");

            refreshPhotoTable();
        });

        photoTable.setRowHeight(28);
        photoTable.setFillsViewportHeight(true);

        photoTable.setSelectionMode(
                ListSelectionModel.SINGLE_SELECTION
        );

        photoTable.setAutoCreateRowSorter(true);
        photoTable.getTableHeader().setReorderingAllowed(false);

        JPanel bottom = new JPanel(new BorderLayout());
        bottom.setOpaque(false);
        bottom.add(photoCountLabel, BorderLayout.WEST);

        panel.add(filterBar, BorderLayout.NORTH);
        panel.add(new JScrollPane(photoTable), BorderLayout.CENTER);
        panel.add(bottom, BorderLayout.SOUTH);

        // 선택한 사진ID를 입력 영역에 자동 입력
        photoTable.getSelectionModel().addListSelectionListener(e -> {

            if (!e.getValueIsAdjusting()
                    && photoTable.getSelectedRow() >= 0) {

                int row = photoTable.convertRowIndexToModel(
                        photoTable.getSelectedRow()
                );

                photoIdField.setText(
                        photoTableModel.getValueAt(row, 0).toString()
                );
            }
        });

        return panel;
    }

    // 사진 등록 및 삭제 영역
    private JPanel createInputPanel() {

        JPanel panel = createSection("촬영 정보 등록 및 삭제");
        panel.setLayout(new BorderLayout(0, 8));

        userIdBox.setEditable(true);
        locationIdBox.setEditable(true);
        cameraIdBox.setEditable(true);
        lensIdBox.setEditable(true);

        JPanel fields = new JPanel(
                new GridLayout(3, 3, 12, 8)
        );
        fields.setOpaque(false);

        fields.add(createField("사진ID (예: PHO101)", photoIdField));
        fields.add(createField("사용자ID", userIdBox));
        fields.add(createField("장소ID", locationIdBox));

        fields.add(createField("카메라ID", cameraIdBox));
        fields.add(createField("렌즈ID", lensIdBox));
        fields.add(createField("촬영일시 (YY/MM/DD)", dateField));

        fields.add(createField("ISO (1~99999)", isoField));
        fields.add(createField("조리개값 (소수 1자리)", apertureField));
        fields.add(createField("셔터스피드 (예: 1/250)", shutterField));

        photoIdField.setToolTipText("최대 10바이트 (예: PHO101)");
        dateField.setToolTipText("YY/MM/DD 형식으로 입력");
        isoField.setToolTipText("예: 100");
        apertureField.setToolTipText(
                "예: 2.8 (최대 99.9, 소수 첫째 자리까지)"
        );
        shutterField.setToolTipText(
                "예: 1/250, 1/60, 0.5, 2"
        );

        dateField.setText(
                LocalDate.now().format(DISPLAY_DATE_FORMAT)
        );

        JPanel buttons = new JPanel(
                new FlowLayout(FlowLayout.RIGHT)
        );
        buttons.setOpaque(false);

        buttons.add(clearButton);
        buttons.add(insertButton);
        buttons.add(deleteButton);

        clearButton.addActionListener(e -> clearInputFields());
        insertButton.addActionListener(e -> insertPhoto());
        deleteButton.addActionListener(e -> deletePhoto());

        panel.add(fields, BorderLayout.CENTER);
        panel.add(buttons, BorderLayout.SOUTH);

        return panel;
    }

    // 공통 패널 생성
    private JPanel createSection(String title) {

        JPanel panel = new JPanel();
        panel.setBackground(Color.WHITE);

        panel.setBorder(BorderFactory.createCompoundBorder(
                BorderFactory.createTitledBorder(title),
                new EmptyBorder(8, 10, 8, 10)
        ));

        return panel;
    }

    // 라벨과 입력 컴포넌트 배치
    private JPanel createField(
            String label,
            JComponent component) {

        JPanel panel = new JPanel(new BorderLayout(0, 4));
        panel.setOpaque(false);

        panel.add(new JLabel(label), BorderLayout.NORTH);
        panel.add(component, BorderLayout.CENTER);

        return panel;
    }

    // DB 연결 상태에 따른 조작 컴포넌트 활성화/비활성화
    private void setDbControlsEnabled(boolean enabled) {

        regionBox.setEnabled(enabled);
        typeBox.setEnabled(enabled);
        feeBox.setEnabled(enabled);

        searchButton.setEnabled(enabled);
        resetButton.setEnabled(enabled);
        syncButton.setEnabled(enabled);

        photoFilterBox.setEnabled(enabled);
        photoKeywordField.setEnabled(enabled);
        photoSearchButton.setEnabled(enabled);
        photoRefreshButton.setEnabled(enabled);

        userIdBox.setEnabled(enabled);
        locationIdBox.setEnabled(enabled);
        cameraIdBox.setEnabled(enabled);
        lensIdBox.setEnabled(enabled);

        photoIdField.setEnabled(enabled);
        dateField.setEnabled(enabled);
        isoField.setEnabled(enabled);
        apertureField.setEnabled(enabled);
        shutterField.setEnabled(enabled);

        clearButton.setEnabled(enabled);
        insertButton.setEnabled(enabled);
        deleteButton.setEnabled(enabled);
    }

    // 프로그램 시작 및 재연결 시 DB 데이터 불러오기
    private void initializeData() {

        if (!DBManager.testConnection()) {

            statusLabel.setText("DB 연결 실패");
            statusLabel.setForeground(Color.PINK);

            setDbControlsEnabled(false);

            JOptionPane.showMessageDialog(
                    this,
                    "Oracle 데이터베이스에 연결할 수 없습니다.\n"
                            + "DB 실행 상태를 확인한 뒤 [DB 재연결]을 눌러주세요.",
                    "연결 오류",
                    JOptionPane.ERROR_MESSAGE
            );

            return;
        }

        statusLabel.setText("Oracle DB 연결됨");
        statusLabel.setForeground(new Color(150, 230, 180));

        setDbControlsEnabled(true);

        try {

            regionBox.setModel(
                    new DefaultComboBoxModel<>(
                            DBManager.getOptions("지역")
                    )
            );

            typeBox.setModel(
                    new DefaultComboBoxModel<>(
                            DBManager.getOptions("촬영유형")
                    )
            );

            feeBox.setModel(
                    new DefaultComboBoxModel<>(
                            DBManager.getOptions("이용요금")
                    )
            );

            userIdBox.setModel(
                    new DefaultComboBoxModel<>(
                            DBManager.getReferenceIds("사용자", "사용자ID")
                    )
            );

            locationIdBox.setModel(
                    new DefaultComboBoxModel<>(
                            DBManager.getReferenceIds("촬영장소", "장소ID")
                    )
            );

            cameraIdBox.setModel(
                    new DefaultComboBoxModel<>(
                            DBManager.getReferenceIds("카메라", "카메라ID")
                    )
            );

            lensIdBox.setModel(
                    new DefaultComboBoxModel<>(
                            DBManager.getReferenceIds("렌즈", "렌즈ID")
                    )
            );

            refreshTable();
            refreshPhotoTable();

        } catch (SQLException e) {

            setDbControlsEnabled(false);
            showError(e);
        }
    }

    // 촬영장소 조회 결과 새로고침
    private void refreshTable() {

        try {

            String region = (String) regionBox.getSelectedItem();
            String type = (String) typeBox.getSelectedItem();
            String fee = (String) feeBox.getSelectedItem();

            List<Object[]> results =
                    DBManager.searchLocations(region, type, fee);

            tableModel.setRowCount(0);

            for (Object[] row : results) {
                tableModel.addRow(row);
            }

            countLabel.setText(
                    "조회 결과: " + results.size() + "건"
            );

        } catch (SQLException e) {
            showError(e);
        }
    }

    // 사진 정보 조회 결과 새로고침
    private void refreshPhotoTable() {

        try {

            String filterColumn =
                    (String) photoFilterBox.getSelectedItem();

            String keyword = photoKeywordField.getText();

            List<Object[]> results =
                    DBManager.searchPhotos(filterColumn, keyword);

            photoTableModel.setRowCount(0);

            for (Object[] row : results) {
                photoTableModel.addRow(row);
            }

            photoCountLabel.setText(
                    "조회 결과: " + results.size() + "건"
            );

        } catch (SQLException e) {
            showError(e);
        }
    }

    // 사진 입력 필드 초기화
    private void clearInputFields() {

        photoIdField.setText("");

        setComboText(userIdBox, "");
        setComboText(locationIdBox, "");
        setComboText(cameraIdBox, "");
        setComboText(lensIdBox, "");

        dateField.setText(
                LocalDate.now().format(DISPLAY_DATE_FORMAT)
        );

        isoField.setText("");
        apertureField.setText("");
        shutterField.setText("");
    }

    // 콤보박스 입력값 가져오기
    private String getComboText(JComboBox<String> box) {

        Object item = box.isEditable()
                ? box.getEditor().getItem()
                : box.getSelectedItem();

        return item == null ? "" : item.toString().trim();
    }

    // 콤보박스 입력값 설정
    private void setComboText(
            JComboBox<String> box,
            String value) {

        box.setSelectedItem(value);

        if (box.isEditable()) {
            box.getEditor().setItem(value);
        }
    }

    // 최대 바이트 길이 검사
    private boolean exceedsMaxBytes(
            String text,
            int maxBytes) {

        return text.getBytes(StandardCharsets.UTF_8).length > maxBytes;
    }

    // 셔터스피드 유효성 검사
    private static boolean isValidShutterSpeed(String shutter) {

        // 분수형 검사 (예: 1/250)
        if (SHUTTER_FRACTION_PATTERN.matcher(shutter).matches()) {

            int denominator =
                    Integer.parseInt(shutter.substring(2));

            return denominator >= 1 && denominator <= 8000;
        }

        // 초 단위 검사 (예: 0.5, 2, 30)
        if (SHUTTER_SECONDS_PATTERN.matcher(shutter).matches()) {

            double seconds = Double.parseDouble(shutter);

            return Double.isFinite(seconds)
                    && seconds > 0
                    && seconds <= 30;
        }

        return false;
    }

    // 데이터베이스 오류 출력
    private void showError(SQLException e) {

        JOptionPane.showMessageDialog(
                this,
                e.getMessage(),
                "데이터베이스 오류",
                JOptionPane.ERROR_MESSAGE
        );
    }

    // 사진 등록 처리
    private void insertPhoto() {

        String photoId =
                photoIdField.getText().trim().toUpperCase();

        String userId =
                getComboText(userIdBox).toUpperCase();

        String locationId =
                getComboText(locationIdBox).toUpperCase();

        String cameraId =
                getComboText(cameraIdBox).toUpperCase();

        String lensId =
                getComboText(lensIdBox).toUpperCase();

        String date = dateField.getText().trim();
        String isoText = isoField.getText().trim();
        String apertureText = apertureField.getText().trim();
        String shutter = shutterField.getText().trim();

        // 1. 필수 입력 항목 검사
        String[] values = {
                photoId, userId, locationId,
                cameraId, lensId, date,
                isoText, apertureText, shutter
        };

        for (String value : values) {

            if (value.isEmpty()) {

                JOptionPane.showMessageDialog(
                        this,
                        "모든 항목을 입력해주세요."
                );

                return;
            }
        }

        // 2. 컬럼 최대 바이트 길이 검사
        if (exceedsMaxBytes(photoId, 10)
                || exceedsMaxBytes(userId, 10)
                || exceedsMaxBytes(locationId, 10)
                || exceedsMaxBytes(cameraId, 10)
                || exceedsMaxBytes(lensId, 10)) {

            JOptionPane.showMessageDialog(
                    this,
                    "ID 항목은 최대 10바이트(영문·숫자 10자) 이내로 입력해주세요."
            );

            return;
        }

        if (exceedsMaxBytes(shutter, 20)) {

            JOptionPane.showMessageDialog(
                    this,
                    "셔터스피드는 최대 20바이트 이내로 입력해주세요."
            );

            return;
        }

        // 3. 셔터스피드 형식 및 범위 검사
        if (!isValidShutterSpeed(shutter)) {

            JOptionPane.showMessageDialog(
                    this,
                    "셔터스피드가 올바르지 않습니다.\n"
                            + "분수형: 1/1 ~ 1/8000\n"
                            + "초 단위: 0보다 크고 30초 이하\n"
                            + "예: 1/250, 1/60, 0.5, 2"
            );

            return;
        }

        // 4. 조리개값 소수 자릿수 검사
        if (!APERTURE_PATTERN.matcher(apertureText).matches()) {

            JOptionPane.showMessageDialog(
                    this,
                    "조리개값은 0.1~99.9 범위의 숫자(소수 첫째 자리까지)로 입력해주세요."
            );

            return;
        }

        try {

            // 5. 숫자 범위 검사
            int iso = Integer.parseInt(isoText);
            double aperture = Double.parseDouble(apertureText);

            if (iso <= 0 || iso > 99999
                    || !Double.isFinite(aperture)
                    || aperture <= 0 || aperture > 99.9) {

                JOptionPane.showMessageDialog(
                        this,
                        "ISO(1~99999) 또는 조리개값(0.1~99.9)의 범위를 확인해주세요."
                );

                return;
            }

            // 6. 촬영일시 형식 및 유효 날짜 검사
            LocalDate.parse(date, STRICT_DATE_FORMAT);

            // 7. DB에 사진 정보 등록
            int result = DBManager.insertPhoto(
                    photoId,
                    userId,
                    locationId,
                    cameraId,
                    lensId,
                    date,
                    iso,
                    aperture,
                    shutter
            );

            if (result > 0) {

                refreshTable();
                refreshPhotoTable();

                JOptionPane.showMessageDialog(
                        this,
                        "사진 정보가 등록되었습니다."
                );

                clearInputFields();
            }

        } catch (NumberFormatException e) {

            JOptionPane.showMessageDialog(
                    this,
                    "ISO와 조리개값은 숫자로 입력해주세요."
            );

        } catch (DateTimeParseException e) {

            JOptionPane.showMessageDialog(
                    this,
                    "촬영일시는 유효한 YY/MM/DD 형식으로 입력해주세요."
            );

        } catch (SQLException e) {

            switch (e.getErrorCode()) {

                case 1:
                    JOptionPane.showMessageDialog(
                            this,
                            "이미 존재하는 사진ID입니다. (ORA-00001)"
                    );
                    break;

                case 1400:
                    JOptionPane.showMessageDialog(
                            this,
                            "필수 입력 항목에 빈 값이 전달되었습니다. (ORA-01400)"
                    );
                    break;

                case 2290:
                    JOptionPane.showMessageDialog(
                            this,
                            "데이터 제약조건에 위배되는 값입니다. (ORA-02290)"
                    );
                    break;

                case 2291:
                    JOptionPane.showMessageDialog(
                            this,
                            "존재하지 않는 사용자, 장소, 카메라 또는 렌즈 ID입니다. (ORA-02291)"
                    );
                    break;

                case 12899:
                    JOptionPane.showMessageDialog(
                            this,
                            "입력값이 허용된 컬럼 길이를 초과했습니다. (ORA-12899)"
                    );
                    break;

                default:
                    showError(e);
            }
        }
    }

    // 사진 삭제 처리
    private void deletePhoto() {

        String photoId =
                photoIdField.getText().trim().toUpperCase();

        if (photoId.isEmpty()) {

            JOptionPane.showMessageDialog(
                    this,
                    "삭제할 사진ID를 입력해주세요."
            );

            return;
        }

        if (exceedsMaxBytes(photoId, 10)) {

            JOptionPane.showMessageDialog(
                    this,
                    "사진ID는 10바이트 이내로 입력해주세요."
            );

            return;
        }

        int confirm = JOptionPane.showConfirmDialog(
                this,
                photoId + " 사진 정보를 삭제하시겠습니까?",
                "사진 삭제 확인",
                JOptionPane.YES_NO_OPTION
        );

        if (confirm != JOptionPane.YES_OPTION) {
            return;
        }

        try {

            int result = DBManager.deletePhoto(photoId);

            if (result > 0) {

                refreshTable();
                refreshPhotoTable();

                JOptionPane.showMessageDialog(
                        this,
                        "사진 정보가 삭제되었습니다."
                );

                clearInputFields();

            } else {

                JOptionPane.showMessageDialog(
                        this,
                        "해당 사진ID가 존재하지 않습니다."
                );
            }

        } catch (SQLException e) {

            switch (e.getErrorCode()) {

                case 2290:
                    JOptionPane.showMessageDialog(
                            this,
                            "촬영횟수가 0보다 작아져 삭제할 수 없습니다.\n"
                                    + "[통계 일괄 갱신] 실행 후 다시 시도해주세요. (ORA-02290)"
                    );
                    break;

                case 2292:
                    JOptionPane.showMessageDialog(
                            this,
                            "다른 테이블에서 참조 중인 데이터라 삭제할 수 없습니다. (ORA-02292)"
                    );
                    break;

                default:
                    showError(e);
            }
        }
    }
}
