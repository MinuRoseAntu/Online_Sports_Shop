using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Net.NetworkInformation;
using System.Security.Cryptography;
using System.Web;

namespace project31
{
    public class main : Connection
    {

        public void insertcat(string name, byte[] image)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO Category1(cname,cimage,status)VALUES(@cname,@cimage,1)", sqlcon);
            cmd.Parameters.AddWithValue("@cname", name);
            cmd.Parameters.AddWithValue("@cimage", image);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        internal DataTable getcategory1()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from category1", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        internal DataTable GetSize()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from Size s,product p where s.pid=p.pid", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        internal DataTable get_sub_cat1(string sid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from subcategory1 where cid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", sid);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }


        internal DataTable getsubDetails(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from subcategory1 where scid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }



        internal DataTable getproduct1(string sid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product where scid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", sid);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        //public void updatecategory(string name, byte[] img, string idd)
        //{
        //    if (img != null)
        //    {
        //        SqlCommand cmd = new SqlCommand("update Category1 set cname=@name,cimage=@img where cid=@idd", sqlcon);
        //        cmd.Parameters.AddWithValue("@name", name);
        //        cmd.Parameters.AddWithValue("@img", img);
        //        cmd.Parameters.AddWithValue("@idd", idd);
        //        cmd.ExecuteNonQuery();
        //    }
        //    else
        //    {
        //        SqlCommand cmd = new SqlCommand("update Category1 set cname=@name where cid=@idd", sqlcon);
        //        cmd.Parameters.AddWithValue("@name", name);
        //        cmd.Parameters.AddWithValue("@idd", idd);
        //        cmd.ExecuteNonQuery();
        //    }
        //}

        internal DataTable getDetails(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from category1 where cid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);

            return dt;
        }

        public void UpdateCatStatus(string cid, string status)
        {
            //sqlcon.Open();
            SqlCommand cmd = new SqlCommand("update Category1 set status=@status where cid=@cid", sqlcon);
            cmd.Parameters.AddWithValue("@cid", cid);
            cmd.Parameters.AddWithValue("@status", status);
            cmd.ExecuteNonQuery();

            cmd = new SqlCommand("update product set status=@status where cid=@cid", sqlcon);
            cmd.Parameters.AddWithValue("@cid", cid);
            cmd.Parameters.AddWithValue("@status", status);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }




        public void updatecategory(string cname, byte[] cimage, string idd)
        {
            if (cimage != null)
            {
                SqlCommand cmd = new SqlCommand("update Category1 set cname=@cname , cimage=@cimage where cid=@cid", sqlcon);
                cmd.Parameters.AddWithValue("@cname", cname);
                cmd.Parameters.AddWithValue("@cimage", cimage);
                cmd.Parameters.AddWithValue("@cid", idd);
                cmd.ExecuteNonQuery();
                sqlcon.Close();
            }
            else
            {
                SqlCommand cmd = new SqlCommand("update Category1 set cname=@cname where cid=@cid", sqlcon);
                cmd.Parameters.AddWithValue("@cname", cname);
                cmd.Parameters.AddWithValue("@cid", idd);
                cmd.ExecuteNonQuery();
                sqlcon.Close();
            }
        }




        //PRODUCT

        public void insertproduct1(string pname, string description, string scid, string Pprice, string Sprice, byte[] pimage, string brand)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO product(pname,description,scid,Pprice,Sprice,pimage,brand,status)VALUES(@pname,@description,@scid,@Pprice,@Sprice,@pimage,@brand,1)", sqlcon);
            cmd.Parameters.AddWithValue("@pname", pname);
            cmd.Parameters.AddWithValue("@description", description);
            cmd.Parameters.AddWithValue("@scid", scid);
            cmd.Parameters.AddWithValue("@Pprice", Pprice);
            cmd.Parameters.AddWithValue("@Sprice", Sprice);

            cmd.Parameters.AddWithValue("@pimage", pimage);
            cmd.Parameters.AddWithValue("@brand", brand);

            cmd.ExecuteNonQuery();
            sqlcon.Close();


        }

        public void updateproduct(string pname, string description, string scid,
                  string Pprice, string Sprice,
                  byte[] pimage, String brand, string pid)
        {
            if (pimage != null)
            {
                SqlCommand cmd = new SqlCommand(
                "update product set pname=@pname, description=@description, scid=@scid, Pprice=@Pprice, Sprice=@Sprice,  pimage=@pimage,brand=@brand where pid=@pid",
                sqlcon);

                cmd.Parameters.AddWithValue("@pname", pname);
                cmd.Parameters.AddWithValue("@description", description);
                cmd.Parameters.AddWithValue("@scid", scid);
                cmd.Parameters.AddWithValue("@Pprice", Pprice);
                cmd.Parameters.AddWithValue("@Sprice", Sprice);

                cmd.Parameters.AddWithValue("@pimage", pimage);
                cmd.Parameters.AddWithValue("@brand", brand);
                cmd.Parameters.AddWithValue("@pid", pid);

                cmd.ExecuteNonQuery();
                sqlcon.Close();
            }
            else
            {
                SqlCommand cmd = new SqlCommand(
                "update product set pname=@pname, description=@description, scid=@scid, Pprice=@Pprice, Sprice=@Sprice, stockqty=@stockqty,brand=@brand where pid=@pid",
                sqlcon);

                cmd.Parameters.AddWithValue("@pname", pname);
                cmd.Parameters.AddWithValue("@description", description);
                cmd.Parameters.AddWithValue("@scid", scid);
                cmd.Parameters.AddWithValue("@Pprice", Pprice);
                cmd.Parameters.AddWithValue("@Sprice", Sprice);
                cmd.Parameters.AddWithValue("@brand", brand);
                cmd.Parameters.AddWithValue("@pid", pid);

                cmd.ExecuteNonQuery();
                sqlcon.Close();
            }
        }

        public void UpdateProdStatus(string pid, string status)
        {
            ////sqlcon.Open();
            SqlCommand cmd = new SqlCommand("update product set status=@status where pid=@pid", sqlcon);
            //cmd.Parameters.AddWithValue("@pid", pid);
            //cmd.Parameters.AddWithValue("@status", status);
            //cmd.ExecuteNonQuery();

            //cmd = new SqlCommand("update product set status=@status where pid=@pid", sqlcon);
            cmd.Parameters.AddWithValue("@pid", pid);
            cmd.Parameters.AddWithValue("@status", status);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }

        internal DataTable getproduct31()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product where status=1", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }


        internal DataTable getproduct()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        internal DataTable getProd(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product where pid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }
        //single product


        // 1. Fetch Product Details
        public DataTable editproduct(string pid)
        {
            // Using product31 based on the common naming convention in your project
            SqlDataAdapter adp = new SqlDataAdapter("select * from product where pid=@pid", sqlcon);
            adp.SelectCommand.Parameters.AddWithValue("@pid", pid);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            return dt;
        }

        // 2. Fetch Available Sizes for a Product
        public DataTable GetSizeOfProduct(string pid)
        {
            // Adjust "size_table" to your actual size table name if different
            SqlDataAdapter adp = new SqlDataAdapter("select * from size where pid=@pid", sqlcon);
            adp.SelectCommand.Parameters.AddWithValue("@pid", pid);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            return dt;
        }

        // 3. Pincode and Delivery Logic
        public DataTable getcustpincode(string pincode)
        {
            // Matches the logic required by btnCheckPin_Click in your view code
            SqlDataAdapter adp = new SqlDataAdapter("select * from pincode where pincode=@pin", sqlcon);
            adp.SelectCommand.Parameters.AddWithValue("@pin", pincode);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            return dt;
        }

        // 4. Insert Order into Database
        public int insertorder(string custid, string pid, string odate, string pname, string sizeid, string quantity, string price, string total_amt)
        {


            // Updated to target 'order31' table with your specific column names
            SqlCommand cmd = new SqlCommand(
          "INSERT INTO order31 ( odate, custid, sizeid, pid, pname, quantity, price, total_amt, status) " +
          "VALUES (@odate, @custid, @sizeid, @pid, @pname, @quantity, @price, @total_amt, 1); " +
          "SELECT SCOPE_IDENTITY();", sqlcon);

            // Mapping arguments to parameters
            cmd.Parameters.AddWithValue("@odate", odate);
            cmd.Parameters.AddWithValue("@custid", custid);
            cmd.Parameters.AddWithValue("@sizeid", sizeid);
            cmd.Parameters.AddWithValue("@pid", pid);
            cmd.Parameters.AddWithValue("@pname", pname);
            cmd.Parameters.AddWithValue("@quantity", quantity);
            cmd.Parameters.AddWithValue("@price", price);
            cmd.Parameters.AddWithValue("@total_amt", total_amt);
            // cmd.Parameters.AddWithValue("@shipdate", shipdate);
            //  cmd.Parameters.AddWithValue("@deliverydate", deliverydate);

            // sqlcon.Open();
            int oid = Convert.ToInt32(cmd.ExecuteScalar()); // gets inserted order id
            sqlcon.Close();

            return oid;
        }

        internal DataTable getbookingadmin() //admin nu ella bookings kanan

        {

            DataTable dt = new DataTable();

            SqlDataAdapter adpt = new SqlDataAdapter("select *from order31 o,Customer1 c where  o.status=2 and c.custid=o.custid", sqlcon);

            adpt.Fill(dt);

            sqlcon.Close();

            return dt;

        }

        public void photo(byte[] imgByte, string oid, int t)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO photoprint(photo)VALUES(@imgByte)" + "SELECT SCOPE_IDENTITY();", sqlcon);
            cmd.Parameters.AddWithValue("@imgByte", imgByte);
            int ph_id = Convert.ToInt32(cmd.ExecuteScalar());
            //cmd.ExecuteNonQuery();

            SqlCommand cmd1 = new SqlCommand("UPDATE order31 set total=@t, photoid=@photoid where oid=@oid", sqlcon);
            cmd1.Parameters.AddWithValue("@t", t);
            cmd1.Parameters.AddWithValue("@oid", oid);
            cmd1.Parameters.AddWithValue("@phid", ph_id);
            cmd1.ExecuteNonQuery();
            sqlcon.Close();
        }




        public void photo1(byte[] imgByte, string oid, int totalCharge, string color, int quantity, string modelid, string size, string name, string number)
        {
            int photoid = 0;

            try
            {
                if (sqlcon.State == ConnectionState.Closed) sqlcon.Open();

                // 1. Insert Logo into 'photoprint' table
                if (imgByte != null)
                {
                    SqlCommand cmdLogo = new SqlCommand("INSERT INTO photoprint(photo) VALUES(@imgByte); SELECT SCOPE_IDENTITY();", sqlcon);
                    cmdLogo.Parameters.AddWithValue("@imgByte", imgByte);
                    photoid = Convert.ToInt32(cmdLogo.ExecuteScalar());
                }

                // 2. Insert details into 'Customization' table
                string customQuery = @"INSERT INTO Customization (modelid, Size, Name, Number, Logo, colour, cprice, status, oid) 
                               VALUES (@mid, @size, @Name, @Number, @Logo, @colour, @cprice, 1, @oid)";

                SqlCommand cmdCustom = new SqlCommand(customQuery, sqlcon);
                cmdCustom.Parameters.AddWithValue("@mid", modelid);
                cmdCustom.Parameters.AddWithValue("@size", size);
                cmdCustom.Parameters.AddWithValue("@Name", name);
                cmdCustom.Parameters.AddWithValue("@Number", number);
                cmdCustom.Parameters.AddWithValue("@Logo", photoid);
                cmdCustom.Parameters.AddWithValue("@colour", color);
                cmdCustom.Parameters.AddWithValue("@cprice", totalCharge);
                cmdCustom.Parameters.AddWithValue("@oid", oid);
                cmdCustom.ExecuteNonQuery();

                // 3. Update 'order31' 
                // FIXED: Ensure parameter names (@phid) match the AddWithValue names
                string orderQuery = "UPDATE order31 SET total_amt = @total_amt, quantity = @quantity, photoid = @phid WHERE oid = @oid";

                SqlCommand cmdOrder = new SqlCommand(orderQuery, sqlcon);
                cmdOrder.Parameters.AddWithValue("@total_amt", totalCharge);
                cmdOrder.Parameters.AddWithValue("@quantity", quantity);
                cmdOrder.Parameters.AddWithValue("@phid", photoid);
                cmdOrder.Parameters.AddWithValue("@oid", oid);
                cmdOrder.ExecuteNonQuery();
            }
            catch (Exception ex)
            {
                throw ex;
            }
            finally
            {
                if (sqlcon.State == ConnectionState.Open) sqlcon.Close();
            }
        }









        public void InsertSize(string pid, string size, string qty)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO Size(pid,size,stockqty,status) VALUES(@pname,@size,@stockqty,1)", sqlcon);
            cmd.Parameters.AddWithValue("@pname", pid);
            cmd.Parameters.AddWithValue("@size", size);
            cmd.Parameters.AddWithValue("@stockqty", qty);
            cmd.ExecuteNonQuery();
            sqlcon.Close();


        }


        internal DataTable GetSizeOfProduct1(string pid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from Size where pid=@pid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("pid", pid);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        internal DataTable editSizeOfProduct1(string pid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT s.sizeid,s.size,s.stockqty,p.pid,p.pname,sc.scid,sc.sname,c.cid,c.cname FROM Size s INNER JOIN product p ON s.pid=p.pid INNER JOIN subcategory1 sc ON p.scid=sc.scid INNER JOIN Category1 c ON sc.cid=c.cid WHERE s.sizeid=@sizeid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@sizeid", pid);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        public void UpdatesizeStatus(string pid, string size, string stockqty, string id)
        {
            ////sqlcon.Open();
            SqlCommand cmd = new SqlCommand("update size set pid=@pid,size=@size,stockqty=@stqy where sizeid=@sizeid", sqlcon);
            //cmd.Parameters.AddWithValue("@pid", pid);
            //cmd.Parameters.AddWithValue("@status", status);
            //cmd.ExecuteNonQuery();

            //cmd = new SqlCommand("update product set status=@status where pid=@pid", sqlcon);
            cmd.Parameters.AddWithValue("@sizeid", id);
            cmd.Parameters.AddWithValue("@pid", pid);
            cmd.Parameters.AddWithValue("@size", size);
            cmd.Parameters.AddWithValue("@stqy", stockqty);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }



        internal DataTable viewproduct1(string idd)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product where scid=@scidd", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@scidd", idd);

            adpt.Fill(dt);
            return dt;
        }

        internal DataTable editproduct1(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product where pid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);

            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getProductBySize(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from size where pid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);

            adpt.Fill(dt);
            return dt;
        }

        internal DataTable deleteproduct(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product where pid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }

        public void insertCustomer1(string fullname, string email, string phno, string password)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO Customer1(fullname,email,phno,password)VALUES(@fullname,@email,@phno,@password)", sqlcon);
            cmd.Parameters.AddWithValue("@fullname", fullname);
            cmd.Parameters.AddWithValue("@email", email);
            cmd.Parameters.AddWithValue("@phno", phno);
            cmd.Parameters.AddWithValue("@password", password);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }


        internal DataTable login(string email, string password)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from Customer1 where email=@email and password=@password", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@email", email);
            adpt.SelectCommand.Parameters.AddWithValue("@password", password);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getcatitem(String dpid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from Category1 where did=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", dpid);

            adpt.Fill(dt);
            return dt;
        }

        public void insertSub_cat(string cid, string sname, byte[] img)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO subcategory1(cid,sname,scimage,status)VALUES(@cid,@sname,@scimage,1)", sqlcon);
            cmd.Parameters.AddWithValue("@cid", cid);
            cmd.Parameters.AddWithValue("@sname", sname);
            cmd.Parameters.AddWithValue("@scimage", img);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        internal DataTable get_sub_cat()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from subcategory1", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        internal DataTable getsubcategory()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from subcategory1 where status=1", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }


        internal DataTable getsubdetails(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from subcategory1 where scid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        internal DataTable viewcategory(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from subcategory1 where cid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        internal DataTable viewsubcategory(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from subcategory1 where cid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);

            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        public void updatesubcategory(string sname, byte[] image, string id)
        {
            if (image != null)
            {
                SqlCommand cmd = new SqlCommand("update subcategory1 set sname=@sname , image=@image where scid=@sid", sqlcon);
                cmd.Parameters.AddWithValue("@sname", sname);
                cmd.Parameters.AddWithValue("@image", image);

                cmd.Parameters.AddWithValue("@sid", id);
                cmd.ExecuteNonQuery();
                sqlcon.Close();
            }
            else
            {
                SqlCommand cmd = new SqlCommand("update subcategory1 set sname=@sname where scid=@sid", sqlcon);
                cmd.Parameters.AddWithValue("@sname", sname);
                cmd.Parameters.AddWithValue("@sid", id);
                cmd.ExecuteNonQuery();
                sqlcon.Close();
            }
        }





        public void insertord1(string odate, string custid, string pid, string pname, string qty, string price, string total_amt, string sizeid)
        {
            sqlcon.Open();
            SqlCommand cmd = new SqlCommand("INSERT INTO order31 (odate,custid,pid,pname,quantity,price,total_amt,status,sizeid)VALUES(@odate,@custid,@pid,@pname,@quantity,@price,@total_amt,1,@sizeid)", sqlcon);
            cmd.Parameters.AddWithValue("@odate", odate);
            cmd.Parameters.AddWithValue("@custid", custid);
            cmd.Parameters.AddWithValue("@pid", pid);
            cmd.Parameters.AddWithValue("@pname", pname);
            cmd.Parameters.AddWithValue("@quantity", qty);
            cmd.Parameters.AddWithValue("@price", price);
            cmd.Parameters.AddWithValue("@total_amt", total_amt);
            cmd.Parameters.AddWithValue("@sizeid", sizeid);

            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        internal DataTable getorder(string id)
        {
            DataTable dt = new DataTable();

            // FIX: We use an INNER JOIN to grab 'pimage' from the products table 
            // where the product ID matches the one in our order table.
            string query = @"SELECT o.*, p.pimage 
                     FROM order31 o 
                     INNER JOIN product p ON o.pid = p.pid 
                     WHERE o.status = 1 AND o.custid = @id";

            SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);

            try
            {
                adpt.Fill(dt);
            }
            finally
            {
                sqlcon.Close();
            }

            return dt;
        }
        internal DataTable CheckIfAlreadythere(string id, string pid, string sizeid)
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where status=1 and custid=@id and pid=@pid and sizeid=@sizeid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.SelectCommand.Parameters.AddWithValue("@pid", pid);
            adpt.SelectCommand.Parameters.AddWithValue("@sizeid", sizeid);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        internal DataTable getorderDetails()
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where status=2", sqlcon);

            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        internal DataTable getbook(string id)
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where status=2 and custid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        internal DataTable gettotal(string id)
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select sum(total_amt) as tot from order31 where custid=@id and status=1", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        public void deleteorder(string idd)
        {
            SqlCommand cmd = new SqlCommand("delete from order31 where oid=@idd", sqlcon);
            cmd.Parameters.AddWithValue("@idd", idd);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }


        //payment session
        public void updatePayment(string idd)
        {
            SqlCommand cmd = new SqlCommand("update order31 set status=2 where custid=@idd and status=1", sqlcon);
            cmd.Parameters.AddWithValue("@idd", idd);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }

        internal DataTable GetPaymentHistory(string id)
        {
            DataTable dt = new DataTable();
            // Filter: status >= 2 (2=Paid, 4=Shipped, 5=Delivered)
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT * FROM order31 o, product p WHERE o.custid=@id AND p.pid=o.pid AND o.status IN (2,4,5) ORDER BY o.odate DESC", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }





        internal DataTable getcanceldetails(string custidd)
        {
            DataTable dt = new DataTable();
            // Ensure status=2 (Booked)
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where custid=@custid and status=2", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@custid", custidd);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        public void cancelorder(string oid)
        {
            if (sqlcon.State == ConnectionState.Open) sqlcon.Close();
            sqlcon.Open();

            // Status 3 means Cancelled
            SqlCommand cmd = new SqlCommand("update order31 set status=3 where oid=@oid and status=2", sqlcon);
            cmd.Parameters.AddWithValue("@oid", oid);
            cmd.ExecuteNonQuery();

            sqlcon.Close();
        }


        internal DataTable getallcancelledorders()
        {
            DataTable dt = new DataTable();
            // Retrieves records marked explicitly as cancelled (status=3), sorted by newest first
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where status=3 order by oid desc", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        //order history
        internal DataTable OrdHist(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 o, product p where o.custid=@id and p.pid=o.pid and o.status in (1,2,4,5)", sqlcon);

            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }




        internal DataTable getbookshipping()
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where status=2", sqlcon);

            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }



        public void shiporder(string oid)
        {
            string cdate = DateTime.Now.ToString("yyyy-MM-dd");
            SqlCommand cmd = new SqlCommand("update order31 set status=4,shipdate=@cdate where oid=@cid and status=2", sqlcon);
            cmd.Parameters.AddWithValue("@cid", oid);
            cmd.Parameters.AddWithValue("@cdate", cdate);
            cmd.ExecuteNonQuery();
            sqlcon.Close();

        }


        internal DataTable getcustdeliveryrep(string custId)
        {
            if (sqlcon.State == ConnectionState.Open) sqlcon.Close();
            DataTable dt = new DataTable();

            // Admin ഡെലിവറി ചെയ്ത് കഴിഞ്ഞ (status=5) ഓർഡറുകൾ മാത്രം കസ്റ്റമർക്ക് കാണിക്കുന്നു
            string query = "select * from order31 where custid=@cid and status=5 order by oid desc";

            SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cid", custId);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        public void deliveryorder(string oid)
        {
            string cdate = DateTime.Now.ToString("yyyy-MM-dd");
            SqlCommand cmd = new SqlCommand("update order31 set status=5,deliverydate=@ddate where oid=@cid and status=4", sqlcon);
            cmd.Parameters.AddWithValue("@cid", oid);
            cmd.Parameters.AddWithValue("@ddate", cdate);
            cmd.ExecuteNonQuery();
            sqlcon.Close();

        }

        internal DataTable getbookdelivery()
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where status=4", sqlcon);

            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        internal DataTable getorderByShip()
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where status=1", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        //RETURN   and cancel report on admin
        //public void updateReturnStatus(string rid, string newStatus)
        //{
        //    string sql = "UPDATE retreason SET status = '" + newStatus + "' WHERE rid = '" + rid + "'";
        //    ExecuteNonQuery(sql);
        //}
        //public DataTable getReturnsByDateRange(string d1, string d2)
        //{
        //    // Ensure the SQL string is fully concatenated
        //    string sql = "SELECT * FROM retreason WHERE currentdate BETWEEN '" + d1 + "' AND '" + d2 + "' ORDER BY rid DESC";

        //    // Return the DataTable using your helper method
        //    return ExecuteQuery(sql);
        //}

        //public DataTable getReturnsAll()
        //{
        //    // Fetches all records from the retreason table, newest first
        //    string sql = "SELECT * FROM retreason ORDER BY rid DESC";
        //    return ExecuteQuery(sql);
        //}



        // Fetch delivered orders for a customer
        internal DataTable getcustdelivery(string id)
        {
            DataTable dt = new DataTable();
            // Added "AND status <> 6" to hide items that have already been returned
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT * FROM order31 WHERE custid=@id AND status=5", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);

            if (sqlcon.State == ConnectionState.Closed) sqlcon.Open();
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }






        public void getreturn(string oid)
        {

            SqlCommand cmd = new SqlCommand("update order31 set status=6 where oid=@cid and status=5", sqlcon);
            cmd.Parameters.AddWithValue("@cid", oid);
            sqlcon.Open();
            cmd.ExecuteNonQuery();
            sqlcon.Close();

        }
        internal DataTable getcustreturn()
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where status=6", sqlcon);

            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        public void recievereturn(string oid)
        {

            SqlCommand cmd = new SqlCommand("update order31 set status=7 where oid=@cid and status=6", sqlcon);
            cmd.Parameters.AddWithValue("@cid", oid);

            cmd.ExecuteNonQuery();
            sqlcon.Close();

        }

        //receive REPORT

        internal DataTable revceiverep()
        {
            DataTable dt = new DataTable();
            // Retrieves orders flagged as fully received (status=7), sorted by newest first
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT * FROM order31 WHERE status = 7 ORDER BY oid DESC", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        public void returmbycust(string oid)
        {

            SqlCommand cmd = new SqlCommand("update order31 set status=6 where oid=@cid and status=5", sqlcon);
            cmd.Parameters.AddWithValue("@cid", oid);

            cmd.ExecuteNonQuery();
            sqlcon.Close();

        }

        public void insertreason(string oid, string pid, string reason, string cdate, string expectretdate)
        {
            string query = "INSERT INTO retreason (oid, pid, reason, currentdate, expectreturn_date, status) " +
                           "VALUES (@oid, @pid, @reason, @cdate, @exrdate, 1)";

            using (SqlCommand cmd = new SqlCommand(query, sqlcon))
            {
                cmd.Parameters.AddWithValue("@oid", oid);
                cmd.Parameters.AddWithValue("@pid", pid);
                cmd.Parameters.AddWithValue("@reason", reason);
                cmd.Parameters.AddWithValue("@cdate", cdate);
                cmd.Parameters.AddWithValue("@exrdate", expectretdate);

                try
                {
                    if (sqlcon.State == ConnectionState.Closed) sqlcon.Open();
                    cmd.ExecuteNonQuery();
                }
                finally
                {
                    sqlcon.Close();
                }
            }
        }


        //FEEDBACK

        // 1. Fetching orders with their specific feedback (JOIN on OID)
        internal DataTable getfeed(string id)
        {
            if (sqlcon.State == ConnectionState.Open) sqlcon.Close();
            DataTable dt = new DataTable();
            // JOIN on both custid AND oid ensures NO DUPLICATES
            string query = @"SELECT o.*, f.ftext 
                     FROM order31 o 
                     LEFT JOIN feedback f ON o.custid = f.custid AND o.oid = f.oid 
                     WHERE o.custid = @id AND (o.status = 5 OR o.status = 8)";

            SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }

        // 2. Insert New Feedback (Now includes OID)
        public void insertfeedback(string oid, string custid, string name, string feedback, string rating, string currentdate)
        {
            if (sqlcon.State == System.Data.ConnectionState.Open) sqlcon.Close();
            sqlcon.Open();

            // Insert into feedback table
            SqlCommand cmd = new SqlCommand("INSERT INTO feedback(oid, custid, fullname, ftext, rating, fdate, status) VALUES(@oid, @custid, @fullname, @ftext, @rating, @fdate, 8)", sqlcon);
            cmd.Parameters.AddWithValue("@oid", oid);
            cmd.Parameters.AddWithValue("@custid", custid);
            cmd.Parameters.AddWithValue("@fullname", name);
            cmd.Parameters.AddWithValue("@ftext", feedback);
            cmd.Parameters.AddWithValue("@rating", rating);
            cmd.Parameters.AddWithValue("@fdate", currentdate);
            cmd.ExecuteNonQuery();

            // Update order31 status to 8
            SqlCommand cmdUpdate = new SqlCommand("UPDATE order31 SET status=8 WHERE oid=@oid", sqlcon);
            cmdUpdate.Parameters.AddWithValue("@oid", oid);
            cmdUpdate.ExecuteNonQuery();

            sqlcon.Close();
        }

        // 3. Edit Existing Feedback
        public void editfb(string oid, string custid, string newFeedback)
        {
            if (sqlcon.State == ConnectionState.Open) sqlcon.Close();
            sqlcon.Open();
            // Updates ONLY the specific feedback text for that specific order
            SqlCommand cmd = new SqlCommand("UPDATE feedback SET ftext=@fb WHERE oid=@oid AND custid=@cid", sqlcon);
            cmd.Parameters.AddWithValue("@fb", newFeedback);
            cmd.Parameters.AddWithValue("@oid", oid);
            cmd.Parameters.AddWithValue("@cid", custid);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }

        // 4. Delete Feedback (Removes row and resets status)
        public void deletefb(string oid, string custid)
        {
            if (sqlcon.State == ConnectionState.Open) sqlcon.Close();
            sqlcon.Open();

            // Step A: Delete specific feedback row
            SqlCommand cmd1 = new SqlCommand("DELETE FROM feedback WHERE oid=@oid AND custid=@cid", sqlcon);
            cmd1.Parameters.AddWithValue("@oid", oid);
            cmd1.Parameters.AddWithValue("@cid", custid);
            cmd1.ExecuteNonQuery();

            // Step B: Reset order31 back to 5 (Delivered) so user can add feedback again
            SqlCommand cmd2 = new SqlCommand("UPDATE order31 SET status=5 WHERE oid=@oid", sqlcon);
            cmd2.Parameters.AddWithValue("@oid", oid);
            cmd2.ExecuteNonQuery();

            sqlcon.Close();
        }

        internal DataTable getfeedbackdetails(string custidd)
        {
            DataTable dt = new DataTable();
            // Ensure status=2 (Booked)
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where custid=@custid and status=6", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@custid", custidd);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }


        internal DataTable getCustomerFeedbackReport(string customerId)
        {
            if (sqlcon.State == ConnectionState.Open) sqlcon.Close();
            DataTable dt = new DataTable();

            // Query filters strictly by the customer session AND forces status=8 (Reviewed)
            string query = @"SELECT o.oid, o.pname, f.ftext 
                    FROM order31 o 
                    INNER JOIN feedback f ON o.custid = f.custid AND o.oid = f.oid 
                    WHERE o.custid = @custid AND o.status = 8 
                    ORDER BY o.oid DESC";

            SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@custid", customerId);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }


        internal DataTable getbooking(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where status in (2,8) and custid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        internal DataTable getDistinctCustomers()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT DISTINCT custid FROM order31", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }



        public void insertComplaint(string custId, string complaintDetails, string cdate)
        {
            SqlCommand cmd = new SqlCommand(
                "INSERT INTO complaints (custid, complaint_details,complaint_date,status) VALUES (@cid, @details,@cdate,9)", sqlcon);

            cmd.Parameters.AddWithValue("@cid", custId);
            cmd.Parameters.AddWithValue("@details", complaintDetails);
            cmd.Parameters.AddWithValue("@cdate", cdate);

            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        //PROFILE

        public DataTable get_customer(string cid)
        {
            DataTable dt = new DataTable();
            // SQL Query matching your 'Customer1' table schema
            string query = "SELECT fullname, email, phno FROM Customer1 WHERE custid = @cid";

            SqlCommand cmd = new SqlCommand(query, sqlcon);
            cmd.Parameters.AddWithValue("@cid", cid);

            SqlDataAdapter adpt = new SqlDataAdapter(cmd);
            try
            {
                adpt.Fill(dt);
            }
            catch (Exception ex)
            {
                // Log error if necessary
            }
            finally
            {
                sqlcon.Close();
            }
            return dt;
        }



        internal DataTable getcustcanceldetail(string id)
        {
            DataTable dt = new DataTable();

            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where status=3 and custid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);

            adpt.Fill(dt);
            sqlcon.Close();

            return dt;
        }


        internal DataTable deliveredadmin()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select oid,odate,custid,pid,pname,quantity,price,total_amt,shipdate,deliverydate,status,(select fullname from Customer1 where Customer1.custid=order31.custid) as fullname from order31 where status=5 ", sqlcon);

            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }


        internal DataTable getfeedback()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from feedback", sqlcon);

            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }



        internal DataTable getproductRep()//product report
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select pname,sum(quantity) s from order31 group by pname order by  s desc;", sqlcon);

            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }


        internal DataTable getCustomerreport()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select distinct custid,fullname from Customer1", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        internal DataTable getcustdetailsadmin(string custid) //admin nu id vech bookings kanan
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select oid,odate,custid,pid,pname,quantity,price,total_amt,shipdate,deliverydate,status,(select fullname from Customer1 where Customer1.custid=order31.custid) as pname from order31 where custid=@custid and status=2", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@custid", custid);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }


        public DataTable getProductSalesReport()
        {
            DataTable dt = new DataTable();
            // Joins Orders with OrderItems and Products to calculate totals per product
            string sql = @"SELECT 
                        p.pname AS [Product Name], 
                        p.category AS [Category], 
                        SUM(oi.quantity) AS [Total Quantity Sold], 
                        SUM(oi.quantity * oi.price) AS [Total Revenue]
                   FROM order31 o
                   INNER JOIN order_items31 oi ON o.oid = oi.oid
                   INNER JOIN products31 p ON oi.pid = p.pid
                   WHERE o.status = 'Completed' -- Optional: only count successful sales
                   GROUP BY p.pname, p.category
                   ORDER BY [Total Revenue] DESC";
            try
            {
                SqlDataAdapter sda = new SqlDataAdapter(sql, sqlcon);
                sda.Fill(dt);
            }
            catch (Exception ex)
            {
                // Log error: ex.Message 
            }
            return dt;
        }


        public DataTable GetOverallFinancials()
        {
            DataTable dt = new DataTable();
            // Calculates Total Sales and Total Number of Items Sold across all time
            string query = @"
        SELECT 
            ISNULL(SUM(CAST(total_amt AS BIGINT)),0) AS LifetimeSales,
            COUNT(oid) as LifetimeOrders
        FROM order31";

            SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon);
            adpt.Fill(dt);
            return dt;
        }

        public DataTable getDetailedItemSales()
        {
            DataTable dt = new DataTable();
            string sql = @"SELECT 
                        o.oid AS [Order #], 
                        o.odate AS [Date], 
                        r.fullname AS [Customer], 
                        p.pname AS [Product], 
                        oi.quantity AS [Qty], 
                        oi.price AS [Unit Price],
                        (oi.quantity * oi.price) AS [Subtotal]
                   FROM order31 o
                   INNER JOIN Customer1 r ON o.custid = r.custid
                   INNER JOIN order_items31 oi ON o.oid = oi.oid
                   INNER JOIN products31 p ON oi.pid = p.pid
                   ORDER BY o.odate DESC";
            try
            {
                SqlDataAdapter sda = new SqlDataAdapter(sql, sqlcon);
                sda.Fill(dt);
            }
            catch { }
            return dt;
        }


        public DataTable GetPerformanceStats()
        {
            DataTable dt = new DataTable();
            /* Calculates current month's performance:
               1. MonthlyRev: Sum of total_amt for current month
               2. TotalOrders: Count of rows for current month
            */
            string query = @"
                SELECT 
                    ISNULL(SUM(CAST(total_amt AS DECIMAL(18,2))), 0) as MonthlyRev,
                    COUNT(oid) as TotalOrders
                FROM order31 
                WHERE MONTH(odate) = MONTH(GETDATE()) 
                AND YEAR(odate) = YEAR(GETDATE())";

            SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon);
            adpt.Fill(dt);
            return dt;
        }



        internal DataTable getOrderDate(string fromDate, string toDate)
        {
            DataTable dt = new DataTable();

            SqlDataAdapter adpt = new SqlDataAdapter(
                "SELECT oid, odate,  pid, pname, quantity, price, total_amt FROM order31 WHERE CONVERT(date, odate) BETWEEN @from AND @to",
                sqlcon);

            adpt.SelectCommand.Parameters.AddWithValue("@from", fromDate);
            adpt.SelectCommand.Parameters.AddWithValue("@to", toDate);

            adpt.Fill(dt);

            return dt;
        }







        //ADMIN DASHBOARD

        public DataTable totalcate()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT COUNT(*) as tc FROM Category1 WHERE status=1", sqlcon);
            adpt.Fill(dt);
            return dt;
        }

        public DataTable totalprd()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT COUNT(*) as tp FROM product WHERE status=1", sqlcon);
            adpt.Fill(dt);
            return dt;
        }

        public DataTable totalcust()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT COUNT(*) as tcs FROM Customer1", sqlcon);
            adpt.Fill(dt);
            return dt;
        }

        public DataTable totOrd()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT COUNT(*) as totOrd FROM order31", sqlcon);
            adpt.Fill(dt);
            return dt;
        }

        // Fetching real recent orders for the table
        public DataTable getRecentOrders()
        {
            DataTable dt = new DataTable();
            // Fetching top 5 most recent orders
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT TOP 5 oid, pname, total_amt, status FROM order31 ORDER BY oid DESC", sqlcon);
            adpt.Fill(dt);
            return dt;
        }



        //pincode
        public void insertpincode(string pincode, string days, string dcharge)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO pincode (pincode,days,delcharge)VALUES(@pincode,@days,@dcharge)", sqlcon);
            cmd.Parameters.AddWithValue("@pincode", pincode);
            cmd.Parameters.AddWithValue("@days", days);
            cmd.Parameters.AddWithValue("@dcharge", dcharge);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        public void deletepincode(string pinid)
        {
            SqlCommand cmd = new SqlCommand("delete from pincode where pinid=@pinid", sqlcon);
            cmd.Parameters.AddWithValue("@pinid", pinid);
            cmd.ExecuteNonQuery();
        }
        internal DataTable getallpincode()
        {
            DataTable b = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from pincode", sqlcon);
            adpt.Fill(b);
            sqlcon.Close();
            return b;
        }

        internal DataTable getcustpincode1(string id)
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from pincode where pincode=@pincode ", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@pincode", id);
            adpt.Fill(dt);
            sqlcon.Close();

            return dt;

        }


        //customer reports
        internal DataTable getdeliveryreportcust(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where status=5 and custid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        public DataTable GetDatewiseReport(string custId, string fromDate, string toDate)
        {
            DataTable dt = new DataTable();

            // The fix: Changed p.cid to p.scid in the INNER JOIN
            string query = @"
        SELECT 
            CAST(o.odate AS DATE) AS ReportDate, 
            c.cname AS CategoryName, 
            p.pname AS ProductName, 
            SUM(o.quantity) AS TotalQty, 
            SUM(CAST(o.total_amt AS DECIMAL(18,2))) AS TotalSpent 
        FROM order31 o 
        INNER JOIN product p ON o.pid = p.pid 
        INNER JOIN Category1 c ON p.scid = c.cid 
        WHERE o.custid = @custid 
          AND o.status = 1 
          AND CAST(o.odate AS DATE) BETWEEN @from AND @to 
        GROUP BY CAST(o.odate AS DATE), c.cname, p.pname 
        ORDER BY ReportDate DESC";

            SqlCommand cmd = new SqlCommand(query, sqlcon);
            cmd.Parameters.AddWithValue("@custid", custId);
            cmd.Parameters.AddWithValue("@from", fromDate);
            cmd.Parameters.AddWithValue("@to", toDate);

            SqlDataAdapter adpt = new SqlDataAdapter(cmd);

            try
            {
                if (sqlcon.State == ConnectionState.Closed) sqlcon.Open();
                adpt.Fill(dt);
            }
            catch (Exception ex)
            {
                // This will now pass if the column names match your DB schema
                throw ex;
            }
            finally
            {
                sqlcon.Close();
            }
            return dt;
        }
        public DataTable GetProductDateReport(string custId, string fromDate, string toDate)
        {
            DataTable dt = new DataTable();

            // The Query: Matches your 'product' (pname, pimage, Sprice) and 'order31' tables
            string query = @"
        SELECT 
            p.pname AS Product, 
            p.pimage AS ProductImage, 
            o.quantity AS Qty, 
            p.Sprice AS UnitPrice, 
            o.total_amt AS Total, 
            CAST(o.odate AS DATE) AS PurchaseDate 
        FROM order31 o 
        INNER JOIN product p ON o.pid = p.pid 
        WHERE o.custid = @custid 
          AND o.status = 1 
          AND CAST(o.odate AS DATE) BETWEEN @from AND @to 
        ORDER BY o.odate DESC";

            // Use 'using' to ensure the command is disposed correctly
            using (SqlCommand cmd = new SqlCommand(query, sqlcon))
            {
                // Adding Parameters to prevent SQL Injection
                cmd.Parameters.AddWithValue("@custid", custId);
                cmd.Parameters.AddWithValue("@from", fromDate);
                cmd.Parameters.AddWithValue("@to", toDate);

                SqlDataAdapter adpt = new SqlDataAdapter(cmd);

                try
                {
                    // Always check connection state before opening
                    if (sqlcon.State == ConnectionState.Closed) sqlcon.Open();

                    adpt.Fill(dt);
                }
                catch (Exception ex)
                {
                    // Re-throwing allows the UI layer to catch the error and show an alert
                    throw ex;
                }
                finally
                {
                    // Always close the connection to prevent 'Pool Reached Max Limit' errors
                    if (sqlcon.State == ConnectionState.Open) sqlcon.Close();
                }
            }
            return dt;
        }




        //admin reports


        internal DataTable adminExists(string username)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from loginadmin where username=@username", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@username", username);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        internal DataTable getItemRep1()
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select pid,pname,sum(quantity) s from order31 group by pid,pname order by  s desc;", sqlcon);

            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        internal DataTable getCustomerOrdersByDate(string custid, string fromDate, string toDate)
        {
            DataTable dt = new DataTable();
            // JOIN order31 with product to get names and details
            string query = @"SELECT o.oid, o.odate, p.pname, o.price, o.quantity, o.total_amt, o.status 
                     FROM order31 o 
                     INNER JOIN product p ON o.pid = p.pid 
                     WHERE o.custid = @cid 
                     AND CONVERT(date, o.odate) BETWEEN @from AND @to 
                     ORDER BY o.odate DESC";

            try
            {
                SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon);
                adpt.SelectCommand.Parameters.AddWithValue("@cid", custid);
                adpt.SelectCommand.Parameters.AddWithValue("@from", fromDate);
                adpt.SelectCommand.Parameters.AddWithValue("@to", toDate);

                adpt.Fill(dt);
            }
            finally
            {
                sqlcon.Close();
            }
            return dt;
        }


        internal DataTable getCustomizationByCustomer(string custId)
        {
            if (sqlcon.State == ConnectionState.Open) sqlcon.Close();
            DataTable dt = new DataTable();

            // ലോഗിൻ ചെയ്ത കസ്റ്റമറുടെ കസ്റ്റമൈസേഷൻ മാത്രം സെലക്ട് ചെയ്യാനുള്ള കൊറി
            string query = @"SELECT o.*, c.Name, c.Number, c.Logo 
                    FROM order31 o 
                    INNER JOIN Customization c ON o.custmid = c.custmid 
                    WHERE o.custid = @custid 
                    ORDER BY o.oid DESC";

            SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@custid", custId);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;

        }


        internal DataTable getComplaints()
        {
            DataTable dt = new DataTable();
            // Fetching from the 'complaints' table based on provided schema
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT * FROM complaints ORDER BY complaint_id DESC", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        internal DataTable getbookshipping1()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 where status=2", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        internal DataTable shipadmin()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select oid,odate,custid,pid,pname,quantity,price,total_amt,shipdate,deliverydate,status,(select fullname from Customer1 where Customer1.custid=order31.custid) as fullname from order31 where status=4 ", sqlcon);

            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        internal DataTable getreasondetails()
        {
            DataTable dt = new DataTable();
            // Fetching from the 'complaints' table based on provided schema
            SqlDataAdapter adpt = new SqlDataAdapter("select r.reason,r.currentdate,r.status, r.rid,r.oid,r.pid,o.custid,p.pid as prt,p.pname as prt2 from retreason r inner join order31 o on r.oid=o.oid inner join product p on o.pid=p.pid inner join Customer1 c on o.custid=c.custid where r.status=1 order by  r.rid DESC", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }


        //CUSTOMIZATION
        // 1. Fetch models based on product ID
        public DataTable get_models(string pid)
        {
            SqlDataAdapter adp = new SqlDataAdapter("SELECT * FROM model31 WHERE pid=@pid", sqlcon);
            adp.SelectCommand.Parameters.AddWithValue("@pid", pid);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            return dt;
        }

        // 2. Insert into Customization table (Based on your SQL structure)

        public void insert_customization(string name, string num, byte[] logo, string colour, string oid)
        {
            if (sqlcon.State == ConnectionState.Closed)
                sqlcon.Open();

            // 1. Insert customization
            SqlCommand cmd = new SqlCommand(
                "INSERT INTO Customization (Name, Number, Logo, Colour, Status) " +
                "VALUES (@name, @num, @logo, @colour, 10); SELECT SCOPE_IDENTITY();",
                sqlcon);

            cmd.Parameters.AddWithValue("@name", name);
            cmd.Parameters.AddWithValue("@num", num);
            cmd.Parameters.AddWithValue("@logo", (object)logo ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@colour", colour);

            int custmid = Convert.ToInt32(cmd.ExecuteScalar());

            // 2. Link with order31
            SqlCommand cmd2 = new SqlCommand(
                "UPDATE order31 SET custmid=@custmid WHERE oid=@oid",
                sqlcon);

            cmd2.Parameters.AddWithValue("@custmid", custmid);
            cmd2.Parameters.AddWithValue("@oid", oid);

            cmd2.ExecuteNonQuery();

            sqlcon.Close();
        }


        //public void insert_customization(string name, string num, byte[] logo, string colour,string oid)
        //{
        //    SqlCommand cmd = new SqlCommand("INSERT INTO Customization ( Name, Number, Logo,colour,status)VALUES ( @name, @num, @logo, @colour,10);SELECT SCOPE_IDENTITY()", sqlcon);


        //   // cmd.Parameters.AddWithValue("@size", size);
        //    cmd.Parameters.AddWithValue("@name", name);
        //    cmd.Parameters.AddWithValue("@num", num);
        //    cmd.Parameters.AddWithValue("@logo", logo);
        //    cmd.Parameters.AddWithValue("@colour", colour);
        //    // SqlParameter logoParam = new SqlParameter("@logo", SqlDbType.VarBinary);
        //    //    logoParam.Value = (object)logo ?? DBNull.Value;
        //    // cmd.Parameters.Add(logoParam);
        //    string custmid=cmd.ExecuteScalar().ToString();
        //    SqlDataAdapter cmd3 = new SqlDataAdapter("select * from Customization ", sqlcon);
        //    DataTable dt1 = new DataTable();
        //    cmd3.Fill(dt1);
        //    if (dt1.Rows.Count > 0)
        //    {
        //        cmd = new SqlCommand("update Customization set oid=@oid where custmid=@custmid", sqlcon);
        //        cmd.Parameters.AddWithValue("@oid", oid);
        //        cmd.Parameters.AddWithValue("@custmid", custmid);
        //        cmd.ExecuteNonQuery();
        //    }

        //    if (sqlcon.State == ConnectionState.Closed) sqlcon.Open();
        //    cmd.ExecuteNonQuery();
        //    sqlcon.Close();
        //}

        public DataTable get_order_with_customization(string uid)
        {

            string query = @"
        SELECT 
            o.oid, o.pid, o.quantity, o.total_amt,
            p.pname, o.price, p.pimage,
            c.Name as CustomName, 
            c.Number as CustomNumber,
            c.Logo
        FROM order31 o
        INNER JOIN product p ON o.pid = p.pid
        LEFT JOIN Customization c ON o.custmid = c.custmid
        WHERE o.custid = @uid AND o.status = 1";

            SqlDataAdapter adp = new SqlDataAdapter(query, sqlcon);
            adp.SelectCommand.Parameters.AddWithValue("@uid", uid);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            return dt;
        }




        // Method to get the most recent order ID for a specific customer
        internal DataTable GetLastOrderId(string uid)
        {
            DataTable dt = new DataTable();
            // Fetching the most recent order for this customer
            string query = "SELECT TOP 1 oid FROM order31 WHERE custid=@custid ORDER BY oid DESC";
            SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@custid", uid);
            adpt.Fill(dt);
            return dt;
        }


        //admin customization

        public DataTable get_all_customizations()
        {
            // Fetches order details, product details, and customization specs
            string query = @"
        SELECT 
            o.oid, 
            cu.fullname, 
            p.pname, 
            c.Size, 
            c.Name as CustomText, 
            c.Number as CustomNumber, 
            c.Logo, 
            c.status
        FROM Customization c
        INNER JOIN order31 o ON c.oid = o.oid
        INNER JOIN product p ON o.pid = p.pid
        INNER JOIN Customer1 cu ON o.custid = cu.custid
        ORDER BY o.oid DESC";

            SqlDataAdapter adp = new SqlDataAdapter(query, sqlcon);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            return dt;
        }

        public void UpdateCustomizationStatus(string oid)
        {
            try
            {
                SqlCommand cmd = new SqlCommand("UPDATE Customization SET status=2 WHERE oid=@oid", sqlcon);

                cmd.Parameters.AddWithValue("@oid", oid);

                if (sqlcon.State == ConnectionState.Closed)
                {
                    sqlcon.Open();
                }

                cmd.ExecuteNonQuery();
            }
            catch (Exception ex)
            {
                // Log error here if needed
            }
            finally
            {
                sqlcon.Close();
            }
        }

        //admin customization
        internal DataTable getcustomadmin()
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from order31 o,Customization c where o.custmid=c.custmid and c.status=10", sqlcon);

            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        internal DataTable getorderBycustm()
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from Customization where status=1", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        public void custmorder(string oid)
        {
            string cdate = DateTime.Now.ToString("yyyy-MM-dd");
            SqlCommand cmd = new SqlCommand("update order31 set status=2,shipdate=@cdate where oid=@cid and status=10", sqlcon);
            cmd.Parameters.AddWithValue("@cid", oid);
            cmd.Parameters.AddWithValue("@cdate", cdate);
            cmd.ExecuteNonQuery();
            sqlcon.Close();

        }

        public void custmorder31(string oid)
        {

            SqlCommand cmd = new SqlCommand("update Customization set status=11 where custmid=@cid", sqlcon);
            cmd.Parameters.AddWithValue("@cid", oid);

            cmd.ExecuteNonQuery();
            sqlcon.Close();

        }

        internal DataTable getCustomizationReport()
        {
            DataTable dt = new DataTable();
            // Retrieves verified customizations mapped against historical customer placement targets
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT * FROM order31 o, Customization c WHERE o.custmid = c.custmid AND c.status = 11 ORDER BY o.oid DESC", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        internal DataTable getCustomizationReportByCustomer(string custId)
        {
            DataTable dt = new DataTable();
            // Joins order and customization details filtered explicitly by the active customer ID session
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT * FROM order31 o, Customization c WHERE o.custmid = c.custmid AND o.custid = @custid ORDER BY o.oid DESC", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@custid", custId);

            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        public DataTable getdamDetails(string rid)
        {
            SqlDataAdapter adp = new SqlDataAdapter("SELECT * FROM retreason r,order31 o, product p where r.oid=o.oid AND r.pid=p.pid AND r.rid=@id", sqlcon);
            adp.SelectCommand.Parameters.AddWithValue("@id", rid);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            return dt;
        }

        public void insertdamprot(string pid, string dqty, string reason, DateTime ddate, string rid)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO damagedreturn(pid,dqty,reason,ddate,status,rid)VALUES(@pid,@dqty,@reason,@ddate,1,@rid)", sqlcon);
            cmd.Parameters.AddWithValue("@pid", pid);
            cmd.Parameters.AddWithValue("@dqty", dqty);
            cmd.Parameters.AddWithValue("@reason", reason);
            cmd.Parameters.AddWithValue("@ddate", ddate);
            cmd.Parameters.AddWithValue("@rid", rid);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        public void updatedam(string pid)
        {
            sqlcon.Open();
            SqlCommand cmd = new SqlCommand("update product set status=0 where pid=@id", sqlcon);
            cmd.Parameters.AddWithValue("@id", pid);

            cmd.ExecuteNonQuery();
            sqlcon.Close();

        }

        public void updatereason(string rid)
        {
            sqlcon.Open();
            SqlCommand cmd = new SqlCommand("update retreason set status=0 where rid=@id ", sqlcon);
            cmd.Parameters.AddWithValue("@id", rid);

            cmd.ExecuteNonQuery();
            sqlcon.Close();

        }

        public void updtretapprov(string rid)
        {

            SqlCommand cmd = new SqlCommand("update retreason set status=0 where rid=@id ", sqlcon);
            cmd.Parameters.AddWithValue("@id", rid);

            cmd.ExecuteNonQuery();
            sqlcon.Close();

        }
    

    //REPORT DAMAGED
    internal DataTable getDamagedProducts()
        {
            DataTable dt = new DataTable();
            // Retrieves logged entries safely sorted by recent logs
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT * FROM damagedreturn ORDER BY ddate DESC", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }

        //public void updatepassword(string user, string id)
        //{
        //    SqlCommand cmd = new SqlCommand("SELECT * FROM Customer1 WHERE email=@email AND password=@password", sqlcon);
        //    cmd.Parameters.AddWithValue("@email", txtEmail.Text);
        //    cmd.Parameters.AddWithValue("@password", txtPassword.Text);
        //    cmd.ExecuteNonQuery();
        //    sqlcon.Close();
        //}

        public void updatepassword1(string user, string id)
        {
            SqlCommand cmd = new SqlCommand("UPDATE Customer1 SET password=@password WHERE email=@email", sqlcon);
            cmd.Parameters.AddWithValue("@email", user.Trim());    
            cmd.Parameters.AddWithValue("@password", id.Trim());

            if (sqlcon.State == ConnectionState.Closed)
            {
                sqlcon.Open();
            }

            int rowsAffected = cmd.ExecuteNonQuery();
            sqlcon.Close();

           
        }
    }
}














    