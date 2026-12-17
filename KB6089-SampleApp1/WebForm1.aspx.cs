using Infragistics.Web.UI.GridControls;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KB6089_SampleApp1
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(Session["data"] == null)
            {
                Session["data"] = GetData();
            }

            WebDataGrid1.DataSource = Session["data"];
        }

        private DataTable GetData()
        {
            DataTable dt = new DataTable();

            // Columns
            dt.Columns.Add("ID", typeof(int));
            dt.Columns.Add("ImageUrl", typeof(String));

            // Rows
            for(int i = 0; i < 5; i++)
            {
                String imageUrl = "";
                if (i % 2 == 0)
                {
                    imageUrl = "/Images/BlueStar.png";
                }
                else
                {
                    imageUrl = "/Images/RedStar.png";
                }
                dt.Rows.Add(new object[] { i, imageUrl });
            }

            // Primary key
            dt.PrimaryKey = new DataColumn[] { dt.Columns["ID"] };

            return dt;
        }
    }
}