import com.mysql.jdbc.Connection;
import java.sql.DriverManager;


/**
 *
 * @author Sonali
 */

public class DBConnection {
    private static final String DB_URL="jdbc:mysql://127.0.0.1/foodmaniacs";
	private static final String USER="Sonali";
	private static final String PASS="sonali11";
	
	public Connection CONN()
	{
		Connection conn=null;

		try
		{
			Class.forName("com.mysql.jdbc.Driver");
			conn= (Connection) DriverManager.getConnection(DB_URL,USER,PASS);
		}
		catch (Exception e)
		{
			
		}
		return conn;
	}

    java.sql.Connection conn() {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }
    
}
    

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

/**
 *
 * @author Sonali
 */

