
import javax.swing.*;
import javax.swing.border.EmptyBorder;
import javax.swing.table.DefaultTableModel;
import java.awt.*;
import java.sql.SQLException;
import java.util.List;
import javax.swing.table.TableRowSorter;
import java.util.Collections;

public class MainFrame extends JFrame {

    // 화면 색상
    private static final Color BACKGROUND =
            new Color(240, 242, 245);
    private static final Color PRIMARY =
            new Color(38, 55, 75);

    // 검색 조건
    private final JComboBox<String> regionBox =
            new JComboBox<>();
    private final JComboBox<String> typeBox =
            new JComboBox<>();
    private final JComboBox<String> feeBox =
            new JComboBox<>();

    // 사진 정보 입력 필드
    private final JTextField photoIdField = new JTextField();
    private final JTextField userIdField = new JTextField();
    private final JTextField locationIdField = new JTextField();
    private final JTextField cameraIdField = new JTextField();
    private final JTextField lensIdField = new JTextField();
    private final JTextField dateField = new JTextField();
    private final JTextField isoField = new JTextField();
    private final JTextField apertureField = new JTextField();
    private final JTextField shutterField = new JTextField();

    // 상태 표시
    private final JLabel statusLabel = new JLabel("DB 연결 확인 중");
    private final JLabel countLabel = new JLabel("조회 결과: 0건");

    // 정렬 상태: 0(기본), 1(오름차순), 2(내림차순)
    private int sortMode = 0;

    private final JButton sortButton =
            new JButton("기본 정렬");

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
                    if (columnIndex == 6) {
                        return Integer.class;
                    }
                    return String.class;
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
            };

    private final JTable photoTable = new JTable(photoTableModel);

    private final JLabel photoCountLabel =
            new JLabel("조회 결과: 0건");

    // 장소별 사진 검색
    private final JTextField photoLocationSearchField =
            new JTextField(10);

    private final JLabel photoLocationNameLabel =
            new JLabel("장소명: 전체 촬영 장소");

    private String selectedPhotoLocation = "";

    private final JTabbedPane tabbedPane = new JTabbedPane();

    public MainFrame() {
        setTitle("사진 촬영 장소 및 촬영 정보 관리 프로그램");
        setSize(1100, 760);
        setMinimumSize(new Dimension(950, 650));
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

    // 상단 제목 영역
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

        panel.add(titles, BorderLayout.WEST);
        panel.add(statusLabel, BorderLayout.EAST);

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

        JButton searchButton = new JButton("조건 검색");
        JButton resetButton = new JButton("초기화");
        JButton syncButton = new JButton("통계 일괄 갱신");

        JPanel buttons = new JPanel(new FlowLayout(FlowLayout.RIGHT));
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
        TableRowSorter<DefaultTableModel> sorter =
                new TableRowSorter<>(tableModel);

        table.setRowSorter(sorter);

        // 촬영횟수 정렬은 버튼으로 제어
        for (int i = 0; i < tableModel.getColumnCount(); i++) {
            sorter.setSortable(i, false);
        }

        applyCountSort();

        sortButton.addActionListener(e -> {
            sortMode = (sortMode + 1) % 3;
            applyCountSort();
        });

        table.getTableHeader().setReorderingAllowed(false);
        table.getColumnModel().getColumn(1).setPreferredWidth(230);

        JPanel bottom = new JPanel(new BorderLayout());
        bottom.setOpaque(false);

        bottom.add(countLabel, BorderLayout.WEST);
        bottom.add(sortButton, BorderLayout.EAST);

        panel.add(new JScrollPane(table), BorderLayout.CENTER);
        panel.add(bottom, BorderLayout.SOUTH);

        // 선택한 장소ID를 사진 등록 영역에 자동 입력
        table.getSelectionModel().addListSelectionListener(e -> {
            if (!e.getValueIsAdjusting()
                    && table.getSelectedRow() >= 0) {

                int row = table.convertRowIndexToModel(
                        table.getSelectedRow()
                );

                locationIdField.setText(
                        tableModel.getValueAt(row, 0).toString()
                );
            }
        });

        return panel;
    }

    // 촬영장소 정렬 기준 변경
    private void applyCountSort() {

        int column = 0;
        SortOrder order = SortOrder.ASCENDING;

        if (sortMode == 1) {
            column = 6;
            sortButton.setText("촬영횟수: 오름차순");

        } else if (sortMode == 2) {
            column = 6;
            order = SortOrder.DESCENDING;
            sortButton.setText("촬영횟수: 내림차순");

        } else {
            sortButton.setText("기본 정렬");
        }

        table.getRowSorter().setSortKeys(
                Collections.singletonList(
                        new RowSorter.SortKey(column, order)
                )
        );
    }

    // 사진 정보 조회 결과 영역
    private JPanel createPhotoTablePanel() {
        JPanel panel = createSection("사진 정보 조회 결과");
        panel.setLayout(new BorderLayout(0, 8));

        photoTable.setRowHeight(28);
        photoTable.setFillsViewportHeight(true);
        photoTable.setSelectionMode(
                ListSelectionModel.SINGLE_SELECTION
        );
        photoTable.setAutoCreateRowSorter(true);

        photoTable.getTableHeader().setReorderingAllowed(false);

        // 장소별 사진 검색 영역
        JPanel searchPanel = new JPanel(
                new FlowLayout(FlowLayout.LEFT)
        );
        searchPanel.setOpaque(false);

        JButton locationSearchButton =
                new JButton("장소별 조회");

        JButton allPhotoButton =
                new JButton("전체 조회");

        searchPanel.add(new JLabel("장소ID"));
        searchPanel.add(photoLocationSearchField);
        searchPanel.add(locationSearchButton);
        searchPanel.add(allPhotoButton);
        searchPanel.add(photoLocationNameLabel);

        panel.add(searchPanel, BorderLayout.NORTH);

        // 장소별 사진 조회
        locationSearchButton.addActionListener(e -> searchPhotosByLocation());

        // Enter 키로 조회
        photoLocationSearchField.addActionListener(e -> searchPhotosByLocation());

        // 전체 사진 조회
        allPhotoButton.addActionListener(e -> {
            selectedPhotoLocation = "";
            photoLocationSearchField.setText("");
            photoLocationNameLabel.setText("장소명: 전체 촬영 장소");

            refreshPhotoTable();
        });

        JButton refreshButton = new JButton("사진 목록 새로고침");

        refreshButton.addActionListener(e -> refreshPhotoTable());

        JPanel bottom = new JPanel(new BorderLayout());
        bottom.setOpaque(false);
        bottom.add(photoCountLabel, BorderLayout.WEST);
        bottom.add(refreshButton, BorderLayout.EAST);

        panel.add(new JScrollPane(photoTable), BorderLayout.CENTER);
        panel.add(bottom, BorderLayout.SOUTH);

        // 선택한 사진 정보를 입력 영역에 자동 입력
        photoTable.getSelectionModel().addListSelectionListener(e -> {
            if (!e.getValueIsAdjusting()
                    && photoTable.getSelectedRow() >= 0) {

                int row = photoTable.convertRowIndexToModel(
                        photoTable.getSelectedRow()
                );

                JTextField[] fields = {
                        photoIdField, userIdField, locationIdField,
                        cameraIdField, lensIdField, dateField,
                        isoField, apertureField, shutterField
                };

                for (int i = 0; i < fields.length; i++) {
                    Object value = photoTableModel.getValueAt(row, i);
                    fields[i].setText(value == null ? "" : value.toString());
                }
            }
        });

        return panel;
    }

    // 사진 등록 및 삭제 영역
    private JPanel createInputPanel() {
        JPanel panel = createSection("촬영 정보 등록 및 삭제");
        panel.setLayout(new BorderLayout(0, 8));

        JPanel fields = new JPanel(new GridLayout(3, 3, 12, 8));
        fields.setOpaque(false);

        fields.add(createField("사진ID", photoIdField));
        fields.add(createField("사용자ID", userIdField));
        fields.add(createField("장소ID", locationIdField));

        fields.add(createField("카메라ID", cameraIdField));
        fields.add(createField("렌즈ID", lensIdField));
        fields.add(createField("촬영일시 (YY/MM/DD)", dateField));

        fields.add(createField("ISO", isoField));
        fields.add(createField("조리개값", apertureField));
        fields.add(createField("셔터스피드", shutterField));

        dateField.setToolTipText("YY/MM/DD");
        isoField.setToolTipText("예: 100");
        apertureField.setToolTipText("예: 2.8");
        shutterField.setToolTipText("예: 1/125");

        JButton insertButton = new JButton("사진 등록");
        JButton deleteButton = new JButton("사진 삭제");
        JButton clearButton = new JButton("입력 초기화");

        JPanel buttons = new JPanel(new FlowLayout(FlowLayout.RIGHT));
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
            String label, JComponent component) {

        JPanel panel = new JPanel(new BorderLayout(0, 4));
        panel.setOpaque(false);

        panel.add(new JLabel(label), BorderLayout.NORTH);
        panel.add(component, BorderLayout.CENTER);

        return panel;
    }

    // 프로그램 시작 시 DB 데이터 불러오기
    private void initializeData() {
        if (!DBManager.testConnection()) {
            statusLabel.setText("DB 연결 실패");
            statusLabel.setForeground(Color.PINK);

            JOptionPane.showMessageDialog(
                    this,
                    "Oracle 데이터베이스에 연결할 수 없습니다.",
                    "연결 오류",
                    JOptionPane.ERROR_MESSAGE
            );
            return;
        }

        statusLabel.setText("Oracle DB 연결됨");
        statusLabel.setForeground(new Color(150, 230, 180));

        try {
            regionBox.setModel(new DefaultComboBoxModel<>(
                    DBManager.getOptions("지역")
            ));

            typeBox.setModel(new DefaultComboBoxModel<>(
                    DBManager.getOptions("촬영유형")
            ));

            feeBox.setModel(new DefaultComboBoxModel<>(
                    DBManager.getOptions("이용요금")
            ));

            refreshTable();
            refreshPhotoTable();

        } catch (SQLException e) {
            showError(e);
        }
    }

    // 조회 결과 새로고침
    private void refreshTable() {
        try {
            List<Object[]> results = DBManager.searchLocations(
                    (String) regionBox.getSelectedItem(),
                    (String) typeBox.getSelectedItem(),
                    (String) feeBox.getSelectedItem()
            );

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

    // 장소별 사진 조회 처리
    private void searchPhotosByLocation() {

        String locationId =
                photoLocationSearchField.getText().trim();

        if (locationId.isEmpty()) {
            JOptionPane.showMessageDialog(
                    this, "장소ID를 입력해주세요."
            );
            return;
        }

        try {
            String locationName =
                    DBManager.getLocationName(locationId);

            if (locationName == null) {
                JOptionPane.showMessageDialog(
                        this, "존재하지 않는 장소ID입니다."
                );
                return;
            }

            selectedPhotoLocation = locationId;

            photoLocationNameLabel.setText(
                    "장소명: " + locationName
            );

            refreshPhotoTable();

        } catch (SQLException e) {
            showError(e);
        }
    }

    // 사진 정보 조회 결과 새로고침
    private void refreshPhotoTable() {
        try {
            List<Object[]> results =
                    DBManager.searchPhotos(selectedPhotoLocation);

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
        JTextField[] fields = {
                photoIdField, userIdField, locationIdField,
                cameraIdField, lensIdField, dateField,
                isoField, apertureField, shutterField
        };

        for (JTextField field : fields) {
            field.setText("");
        }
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

        String photoId = photoIdField.getText().trim();
        String userId = userIdField.getText().trim();
        String locationId = locationIdField.getText().trim();
        String cameraId = cameraIdField.getText().trim();
        String lensId = lensIdField.getText().trim();
        String date = dateField.getText().trim();
        String isoText = isoField.getText().trim();
        String apertureText = apertureField.getText().trim();
        String shutter = shutterField.getText().trim();

        // 필수 입력 항목 검사
        String[] values = {
                photoId, userId, locationId,
                cameraId, lensId, date,
                isoText, apertureText, shutter
        };

        for (String value : values) {
            if (value.isEmpty()) {
                JOptionPane.showMessageDialog(
                        this, "모든 항목을 입력해주세요."
                );
                return;
            }
        }

        try {
            // 숫자 형식 검사
            int iso = Integer.parseInt(isoText);
            double aperture = Double.parseDouble(apertureText);

            if (iso <= 0 || iso > 99999
                    || !Double.isFinite(aperture)
                    || aperture <= 0 || aperture > 99.9) {
                JOptionPane.showMessageDialog(
                        this, "ISO 또는 조리개값의 범위를 확인해주세요."
                );
                return;
            }

            java.time.LocalDate.parse(
                    date,
                    java.time.format.DateTimeFormatter
                            .ofPattern("uu/MM/dd")
                            .withResolverStyle(
                                    java.time.format.ResolverStyle.STRICT
                            )
            );

            int result = DBManager.insertPhoto(
                    photoId, userId, locationId,
                    cameraId, lensId, date,
                    iso, aperture, shutter
            );

            if (result > 0) {
                refreshTable();
                refreshPhotoTable();

                JOptionPane.showMessageDialog(
                        this, "사진 정보가 등록되었습니다."
                );

                clearInputFields();
            }

        } catch (NumberFormatException e) {
            JOptionPane.showMessageDialog(
                    this, "ISO와 조리개값은 숫자로 입력해주세요."
            );

        } catch (java.time.format.DateTimeParseException e) {
            JOptionPane.showMessageDialog(
                    this, "촬영일시는 YY/MM/DD 형식으로 입력해주세요."
            );

        } catch (SQLException e) {
            if (e.getErrorCode() == 1) {
                JOptionPane.showMessageDialog(
                        this, "이미 존재하는 사진ID입니다."
                );
            } else if (e.getErrorCode() == 2291) {
                JOptionPane.showMessageDialog(
                        this, "존재하지 않는 사용자, 장소 또는 장비 ID입니다."
                );
            } else {
                showError(e);
            }
        }
    }


    // 사진 삭제 처리
    private void deletePhoto() {

        String photoId = photoIdField.getText().trim();

        if (photoId.isEmpty()) {
            JOptionPane.showMessageDialog(
                    this, "삭제할 사진ID를 입력해주세요."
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
                        this, "사진 정보가 삭제되었습니다."
                );

                clearInputFields();

            } else {
                JOptionPane.showMessageDialog(
                        this, "해당 사진ID가 존재하지 않습니다."
                );
            }

        } catch (SQLException e) {
            showError(e);
        }
    }
}
