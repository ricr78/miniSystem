<%-- 
    Document   : todo
    Created on : 28 oct 2025, 16:28:04
    Author     : ricar
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Datos.Conexion"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <%Conexion conexion = new Conexion(); Connection cnn = conexion.getConnection();
        String idSeleccionar ="";
            String seleccionar = request.getParameter("seleccionar");
            String regresar = request.getParameter("regresar");
            String editar = request.getParameter("editar");
            String actualizar = request.getParameter("actualizar");
            String eliminar = request.getParameter("eliminar");
            String borrar = request.getParameter("borrar");
            
            String codigo = request.getParameter("codigo");
            String nombre = request.getParameter("nombre");
            String descripcion = request.getParameter("descripcion");
            String cantidad = request.getParameter("cantidad");
            String precio = request.getParameter("precio");
            
        %>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    </head>
    <body>
        <form method="POST">
            <table class="table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Codigo</th>
                        <th>Nombre</th>
                        <th>Descripcion</th>
                        <th>Cantidad</th>
                        <th>Precio</th>
                        <th>Fecha</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    PreparedStatement ejecutar;
                    ResultSet matrices;
                    String consulta = "";
                    String consultaE ="";
                    String consultaD ="";
                    if(seleccionar != null){
                    
                            consulta = "SELECT*FROM productos WHERE id = ?";
                            ejecutar = cnn.prepareStatement(consulta);
                            ejecutar.setString(1, seleccionar);
                            matrices = ejecutar.executeQuery();
                            

                       
                    }else if(regresar != null){
                            consulta = "SELECT*FROM productos";
                            ejecutar = cnn.prepareStatement(consulta);
                            matrices = ejecutar.executeQuery();
                    }else if(actualizar != null){
                            consultaE = "UPDATE productos SET codigo =?, ";
                            consultaE += "nombre =?, descripcion =?, stock=?, precio_unitario =? WHERE id = ?";
                            ejecutar = cnn.prepareStatement(consultaE);

                            ejecutar.setString(1, codigo);
                            ejecutar.setString(2, nombre);
                            ejecutar.setString(3, descripcion);
                            ejecutar.setString(4, cantidad);
                            ejecutar.setString(5, precio);
                            ejecutar.setString(6, actualizar);
                            ejecutar.executeUpdate();
                            
                            consultaE = "SELECT*FROM productos ";
                            ejecutar = cnn.prepareStatement(consultaE);
                           matrices = ejecutar.executeQuery();
                    }else if(editar != null){
                            consultaE = "SELECT*FROM productos WHERE id = ?";
                            ejecutar = cnn.prepareStatement(consultaE);
                            ejecutar.setString(1, editar);
                            matrices = ejecutar.executeQuery();
                    }else if(borrar != null){
                            consultaD = "DELETE FROM productos WHERE id = ?";
                            ejecutar = cnn.prepareStatement(consultaD);
                            ejecutar.setString(1, borrar);
                            ejecutar.executeUpdate();

                            consultaD = "SELECT*FROM productos";
                            ejecutar = cnn.prepareStatement(consultaD);
                            matrices = ejecutar.executeQuery();
                    }else if(eliminar != null){
                            consultaD = "SELECT*FROM productos WHERE id = ?";
                            ejecutar = cnn.prepareStatement(consultaD);
                            ejecutar.setString(1, eliminar);
                            matrices = ejecutar.executeQuery();
                    }else{
                            consulta = "SELECT*FROM productos";
                            ejecutar = cnn.prepareStatement(consulta);
                            matrices = ejecutar.executeQuery();
                    }
                    
                   
                    
                    
                    
                    
                     while(matrices.next()){//le da el acceso a tener el registro de la DB
                            idSeleccionar = matrices.getString("id");// almacena el id en la variable
                            String filas ="";
                            
                            if (editar != null) {
                                filas += " <form method ='POST'>";
                                filas += " <tr>";
                                filas += "<td><input type='hidden' class='form-control' value='" + idSeleccionar + "' />" + idSeleccionar + "</td>";
                                filas += "<td><input type='text' class='form-control' name='codigo' value='" + matrices.getString("codigo") + "' /></td>";
                                filas += "<td><input type='text' class='form-control' name='nombre' value='" + matrices.getString("nombre") + "' /></td>";
                                filas += "<td><input type='text' class='form-control' name='descripcion' value='" + matrices.getString("descripcion") + "' /></td>";
                                filas += "<td><input type='number' class='form-control' name='cantidad' value='" + matrices.getString("stock") + "' /></td>";
                                filas += "<td><input type='number' class='form-control' name='precio' value='" + matrices.getString("precio_unitario") + "' /></td>";
                                filas += "<td><input type='hidden' class='form-control' name='fecha' value='" + matrices.getString("fecha_registro") + "' /></td>";
                                filas += "<td><button type='submit' name='actualizar'value='" + idSeleccionar + "' class='btn btn-dark'>Confirmar</button> ";
                                filas += "<button type='submit' class='btn btn-danger'>Cancelar</button></td>";
                                filas += " </tr>";
                                filas += " </form>";
                            }else{
                            filas+="<tr>";
                            filas+="<td>"+idSeleccionar+"</td>";
                            filas+="<td>"+matrices.getString("codigo")+"</td>";
                            filas+="<td>"+matrices.getString("nombre")+"</td>";
                            filas+="<td>"+matrices.getString("descripcion")+"</td>";
                            filas+="<td>"+matrices.getString("stock")+"</td>";
                            filas+="<td>"+matrices.getString(6)+"</td>";
                            filas+="<td>"+matrices.getString(7)+"</td>";
                            filas+="<td>";
                            
                            if(seleccionar != null){
                                filas+="<button type='submit' name='regresar' class='btn btn-dark'>Regresar</button>";
                            }else{
                                filas+="<button type='submit' name='seleccionar' value='"+idSeleccionar+"' class='btn btn-dark'>seleccionar</button>";
                            }
                           
                            filas += "<button type='submit' name='editar'value='" + idSeleccionar + "' class='btn btn-success'>Editar</button>";;
                            
                            if(eliminar != null){
                                filas+="<button type='submit' name='borrar' value='"+idSeleccionar+"' class='btn btn-warning'>Confirmar</button>";
                                filas+="<button type='submit'  class='btn btn-danger'>Cancelar</button>";
                            }else{
                                filas+="<button type='submit' name='eliminar' value='"+idSeleccionar+"' class='btn btn-danger'>Eliminar</button>";
                            }
                            
                            filas+="</td>";
                            filas+="</tr>";
                            }
                            
                            out.print(filas);
                        }
                    %>
                </tbody>
            </table>

        </form>
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.min.js" integrity="sha384-G/EV+4j2dNv+tEPo3++6LCgdCROaejBqfUeNjuKAiuXbjrxilcCdDz6ZAVfHWe1Y" crossorigin="anonymous"></script>
    </body>
</html>
