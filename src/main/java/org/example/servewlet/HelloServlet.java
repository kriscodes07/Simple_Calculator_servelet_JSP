package org.example.servewlet;

import java.io.*;

import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet("/HelloServlet")
public class HelloServlet extends HttpServlet {

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {

        String num1=request.getParameter("n1");
        String num2=request.getParameter("n2");

        int  n1=Integer.parseInt(num1);
        int  n2=Integer.parseInt(num2);
        int result=0;

        if(request.getParameter("bt1") !=null){
            result=n1+n2;

        } else if (request.getParameter("bt3") !=null) {
            result=n1*n2;
            
        }else if (request.getParameter("bt2") !=null) {
            result=n1-n2;

        }else if (request.getParameter("bt4") !=null) {
            result=n1/n2;

        }else  if (request.getParameter("bt5") !=null) {
            num1="";
            num2="";
            result=0;
        }


      //  response.getWriter().append("Ans="+result);

        response.sendRedirect("index.jsp?result="+result);



    }



    public void destroy() {
    }
}