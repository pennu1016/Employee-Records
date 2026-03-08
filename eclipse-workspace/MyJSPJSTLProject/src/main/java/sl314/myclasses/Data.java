package sl314.myclasses;

import java.sql.*;

public class Data {

    Connection con;

    public Data(Connection con)
    {
        this.con = con;
    }

    public ResultSet reload()
    {
        ResultSet rs = null;

        try
        {
            Statement st = con.createStatement();
            rs = st.executeQuery("select * from projectcode");
        }
        catch(SQLException se)
        {
            se.printStackTrace();
        }

        return rs;
    }
}