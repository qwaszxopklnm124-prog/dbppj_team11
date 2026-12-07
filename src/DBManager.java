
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

        Connection conn =
                DriverManager.getConnection(URL, USER, PASSWORD);

        return conn;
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

    // 검색 조건 목록 조회
    public static String[] getOptions(String column)
            throws SQLException {

        if (!column.equals("지역")
                && !column.equals("촬영유형")
                && !column.equals("이용요금")) {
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

    // 촬영 장소 복합 조건 검색
    public static List<Object[]> searchLocations(
            String region, String type, String fee)
            throws SQLException {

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

            pstmt.setString(1, region);
            pstmt.setString(2, region);
            pstmt.setString(3, type);
            pstmt.setString(4, type);
            pstmt.setString(5, fee);
            pstmt.setString(6, fee);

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

    // 장소ID를 이용한 장소명 조회
    public static String getLocationName(String locationId)
            throws SQLException {

        String sql =
                "SELECT \"장소명\" FROM \"촬영장소\" " +
                        "WHERE \"장소ID\" = ?";

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, locationId);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getString(1);
                }
            }
        }

        return null;
    }

    // 전체 사진 정보 조회
    public static List<Object[]> searchPhotos()
            throws SQLException {

        return searchPhotos("");
    }

    // 전체 또는 장소별 사진 정보 조회
    public static List<Object[]> searchPhotos(String locationId)
            throws SQLException {

        String sql =
                "SELECT \"사진ID\", \"사용자ID\", \"장소ID\", " +
                        "\"카메라ID\", \"렌즈ID\", " +
                        "TO_CHAR(\"촬영일시\", 'YY/MM/DD'), " +
                        "\"ISO\", \"조리개값\", \"셔터스피드\" " +
                        "FROM \"사진\" ";

        if (!locationId.isEmpty()) {
            sql += "WHERE \"장소ID\" = ? ";
        }

        sql += "ORDER BY \"사진ID\"";

        List<Object[]> results = new ArrayList<>();

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            if (!locationId.isEmpty()) {
                pstmt.setString(1, locationId);
            }

            try (ResultSet rs = pstmt.executeQuery()) {

                while (rs.next()) {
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

                    results.add(row);
                }
            }
        }

        return results;
    }

    // 장소별 촬영횟수 일괄 갱신
    public static void syncPhotoCount() throws SQLException {

        String sql = "{call SYNC_PHOTO_COUNT}";

        try (Connection conn = getConnection();
             CallableStatement cstmt = conn.prepareCall(sql)) {

            cstmt.executeUpdate();
        }
    }

    // 사진 정보 등록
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

    // 사진 정보 삭제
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
