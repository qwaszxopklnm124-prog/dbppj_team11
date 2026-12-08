import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DBManager {

    private static final String URL =
            "jdbc:oracle:thin:@//localhost:1521/XEPDB1";
    private static final String USER = "DBPROJECT";
    private static final String PASSWORD = "1234";

    // JDBC 드라이버 적재 및 데이터베이스 연결
    public static Connection getConnection()
            throws SQLException {

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("JDBC 드라이버 적재 실패", e);
        }

        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    // 데이터베이스 연결 상태 확인
    public static boolean testConnection() {
        try (Connection conn = getConnection()) {
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 검색 조건 목록 조회 (Statement 사용, null 안전 검증 적용)
    public static String[] getOptions(String column)
            throws SQLException {

        if (!"지역".equals(column)
                && !"촬영유형".equals(column)
                && !"이용요금".equals(column)) {
            throw new IllegalArgumentException("잘못된 컬럼명");
        }

        List<String> options = new ArrayList<>();
        options.add("전체");

        String sql = "SELECT DISTINCT \"" + column
                + "\" FROM \"촬영장소\" ORDER BY 1";

        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                String value = rs.getString(1);
                if (value != null) {
                    options.add(value);
                }
            }
        }

        return options.toArray(new String[0]);
    }

    // 사진 등록용 참조 ID 목록 조회 (화이트리스트 검증)
    public static String[] getReferenceIds(String table, String idColumn)
            throws SQLException {

        boolean valid =
                ("사용자".equals(table) && "사용자ID".equals(idColumn))
                        || ("촬영장소".equals(table) && "장소ID".equals(idColumn))
                        || ("카메라".equals(table) && "카메라ID".equals(idColumn))
                        || ("렌즈".equals(table) && "렌즈ID".equals(idColumn));

        if (!valid) {
            throw new IllegalArgumentException("허용되지 않은 테이블 또는 컬럼명입니다.");
        }

        List<String> ids = new ArrayList<>();
        ids.add("");

        String sql = "SELECT \"" + idColumn + "\" FROM \"" + table
                + "\" ORDER BY \"" + idColumn + "\"";

        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                String id = rs.getString(1);
                if (id != null) {
                    ids.add(id);
                }
            }
        }

        return ids.toArray(new String[0]);
    }

    // 촬영 장소 복합 조건 검색 (PreparedStatement)
    public static List<Object[]> searchLocations(
            String region, String type, String fee)
            throws SQLException {

        String safeRegion = (region == null || region.trim().isEmpty()) ? "전체" : region;
        String safeType = (type == null || type.trim().isEmpty()) ? "전체" : type;
        String safeFee = (fee == null || fee.trim().isEmpty()) ? "전체" : fee;

        String sql =
                "SELECT \"장소ID\", \"장소명\", \"지역\", " +
                        "\"촬영유형\", \"실내외여부\", " +
                        "\"이용요금\", \"촬영횟수\" " +
                        "FROM \"촬영장소\" " +
                        "WHERE (? = '전체' OR \"지역\" = ?) " +
                        "AND (? = '전체' OR \"촬영유형\" = ?) " +
                        "AND (? = '전체' OR \"이용요금\" = ?) " +
                        "ORDER BY \"장소ID\"";

        List<Object[]> results = new ArrayList<>();

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, safeRegion);
            pstmt.setString(2, safeRegion);
            pstmt.setString(3, safeType);
            pstmt.setString(4, safeType);
            pstmt.setString(5, safeFee);
            pstmt.setString(6, safeFee);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Object[] row = new Object[7];
                    row[0] = rs.getString(1);
                    row[1] = rs.getString(2);
                    row[2] = rs.getString(3);
                    row[3] = rs.getString(4);
                    row[4] = rs.getString(5);
                    row[5] = rs.getString(6);
                    row[6] = rs.getInt(7);
                    results.add(row);
                }
            }
        }

        return results;
    }

    // 전체 사진 정보 조회 (Statement)
    public static List<Object[]> searchPhotos()
            throws SQLException {

        String sql =
                "SELECT \"사진ID\", \"사용자ID\", \"장소ID\", " +
                        "\"카메라ID\", \"렌즈ID\", " +
                        "TO_CHAR(\"촬영일시\", 'YY/MM/DD'), " +
                        "\"ISO\", \"조리개값\", \"셔터스피드\" " +
                        "FROM \"사진\" " +
                        "ORDER BY \"사진ID\"";

        List<Object[]> results = new ArrayList<>();

        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                results.add(mapPhotoRow(rs));
            }
        }

        return results;
    }

    // 사진 정보 조건 검색 (PreparedStatement)
    public static List<Object[]> searchPhotos(String filterColumn, String keyword)
            throws SQLException {

        String trimmedKeyword = (keyword == null) ? "" : keyword.trim();
        if (trimmedKeyword.isEmpty()) {
            return searchPhotos();
        }

        String likePattern = "%" + trimmedKeyword.toUpperCase() + "%";
        String baseSelect =
                "SELECT \"사진ID\", \"사용자ID\", \"장소ID\", " +
                        "\"카메라ID\", \"렌즈ID\", " +
                        "TO_CHAR(\"촬영일시\", 'YY/MM/DD'), " +
                        "\"ISO\", \"조리개값\", \"셔터스피드\" " +
                        "FROM \"사진\" ";

        String sql;
        boolean searchAll = (filterColumn == null || "전체".equals(filterColumn));

        if (searchAll) {
            sql = baseSelect
                    + "WHERE UPPER(\"사진ID\") LIKE ? "
                    + "OR UPPER(\"사용자ID\") LIKE ? "
                    + "OR UPPER(\"장소ID\") LIKE ? "
                    + "OR UPPER(\"카메라ID\") LIKE ? "
                    + "OR UPPER(\"렌즈ID\") LIKE ? "
                    + "ORDER BY \"사진ID\"";
        } else {
            if (!"사진ID".equals(filterColumn)
                    && !"사용자ID".equals(filterColumn)
                    && !"장소ID".equals(filterColumn)
                    && !"카메라ID".equals(filterColumn)
                    && !"렌즈ID".equals(filterColumn)) {
                throw new IllegalArgumentException("잘못된 사진 검색 조건입니다.");
            }
            sql = baseSelect
                    + "WHERE UPPER(\"" + filterColumn + "\") LIKE ? "
                    + "ORDER BY \"사진ID\"";
        }

        List<Object[]> results = new ArrayList<>();

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            if (searchAll) {
                for (int i = 1; i <= 5; i++) {
                    pstmt.setString(i, likePattern);
                }
            } else {
                pstmt.setString(1, likePattern);
            }

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    results.add(mapPhotoRow(rs));
                }
            }
        }

        return results;
    }

    private static Object[] mapPhotoRow(ResultSet rs) throws SQLException {
        Object[] row = new Object[9];
        row[0] = rs.getString(1);
        row[1] = rs.getString(2);
        row[2] = rs.getString(3);
        row[3] = rs.getString(4);
        row[4] = rs.getString(5);
        row[5] = rs.getString(6);
        row[6] = rs.getInt(7);
        row[7] = rs.getDouble(8);
        row[8] = rs.getString(9);
        return row;
    }

    // 장소별 촬영횟수 일괄 갱신 (CallableStatement)
    public static void syncPhotoCount() throws SQLException {
        String sql = "{call SYNC_PHOTO_COUNT}";

        try (Connection conn = getConnection();
             CallableStatement cstmt = conn.prepareCall(sql)) {
            cstmt.executeUpdate();
        }
    }

    // 사진 정보 등록 (INSERT -> 트리거 자동 실행)
    public static int insertPhoto(
            String photoId, String userId,
            String locationId, String cameraId,
            String lensId, String date,
            int iso, double aperture, String shutter)
            throws SQLException {

        String sql =
                "INSERT INTO \"사진\" " +
                        "(\"사진ID\", \"사용자ID\", \"장소ID\", " +
                        "\"카메라ID\", \"렌즈ID\", \"촬영일시\", " +
                        "\"ISO\", \"조리개값\", \"셔터스피드\") " +
                        "VALUES (?, ?, ?, ?, ?, " +
                        "TO_DATE(?, 'RR/MM/DD'), ?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, photoId);
            pstmt.setString(2, userId);
            pstmt.setString(3, locationId);
            pstmt.setString(4, cameraId);
            pstmt.setString(5, lensId);
            pstmt.setString(6, date);
            pstmt.setInt(7, iso);
            pstmt.setDouble(8, aperture);
            pstmt.setString(9, shutter);

            return pstmt.executeUpdate();
        }
    }

    // 사진 정보 삭제 (DELETE -> 트리거 자동 실행)
    public static int deletePhoto(String photoId)
            throws SQLException {

        String sql = "DELETE FROM \"사진\" WHERE \"사진ID\" = ?";

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, photoId);
            return pstmt.executeUpdate();
        }
    }
}