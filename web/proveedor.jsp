<%@page import="javax.swing.table.DefaultTableModel"%>
<%@page import="modelo.Proveedor"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Proveedores</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
    </head>
    <body>
        <nav class="navbar navbar-expand-sm navbar-dark bg-dark">
            <div class="container-fluid">
                <div class="collapse navbar-collapse" id="mynavbar">
                    <ul class="navbar-nav me-auto">
                        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="index.jsp">Inicio</a>
        </li>   
                        <li class="nav-item">
                            <a class="nav-link" href="marca.jsp">Marcas</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="producto.jsp">Productos</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="puesto.jsp">Puestos</a>
                        </li>
                         <li class="nav-item">
                            <a class="nav-link" href="empleado.jsp">Empleados</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="cliente.jsp">Clientes</a>
                        </li>
                         <li class="nav-item">
                            <a class="nav-link" href="proveedor.jsp">Proveedores</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="venta.jsp">Ventas</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="compra.jsp">Compras</a>
                        </li> 
                    </ul>
                    <!-- Botón de cerrar sesión -->
                    <a href="logout.jsp" class="btn btn-danger ml-3">Cerrar Sesión</a>
                </div>
            </div>
        </nav>
        <h1>Formulario Proveedores</h1>
        
        <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modal_proveedor" onclick="limpiar()">Nuevo</button>
        
        <div class="modal" id="modal_proveedor">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-body">
                            <form action="sr_proveedor" method="post" class="form-group">
                            <label for="lbl_id"><b>ID:</b></label>
                            <input type="text" name="txt_id" id="txt_id" class="form-control" value="0" readonly>
                            <label for="lbl_proveedor"><b>Proveedor</b></label>
                            <input type="text" name="txt_proveedor" id="txt_proveedor" class="form-control" placeholder="Ejemplo: Marca1" required>
                            <label for="lbl_nit"><b>NIT</b></label>
                            <input type="text" name="txt_nit" id="txt_nit" class="form-control" placeholder="Ejemplo: Marca1" required>
                            <label for="lbl_direccion"><b>Direccion</b></label>
                            <input type="text" name="txt_direccion" id="txt_direccion" class="form-control" placeholder="Ejemplo: Marca1" required>
                            <label for="lbl_direccion"><b>Telefono</b></label>
                            <input type="text" name="txt_telefono" id="txt_telefono" class="form-control" placeholder="Ejemplo: Marca1" required>
                           
                            <br>
                            <button name="btn_agregar" id="btn_agregar" value="agregar" class="btn btn-primary">Agregar</button>
                            <button name="btn_modificar" id="btn_modificar" value="modificar" class="btn btn-success">Modificar</button>
                            <button name="btn_eliminar" id="btn_eliminar" value="eliminar" class="btn btn-danger" onclick="javascript:if(!confirm('¿Desea eliminar?'))return false">Eliminar</button>
                        </form>  
                    </div>
                    
                          <div class="modal-footer">
                            <button type="button" class="btn btn-warning" data-bs-dismiss="modal">Cerrar</button>
                           </div>
                    
                </div>
            </div>
        </div>
        
        <br>
        
        <table class="table table-striped">
            <thead>
                <tr>
                  <th>Codigo</th>
                  <th>Proveedor</th>
                  <th>NIT</th>
                  <th>Direccion</th>
                  <th>Telefono</th>
                </tr>
            </thead>
            <tbody id="tbl_proveedores">
                <%
                 Proveedor proveedor = new Proveedor();
                 DefaultTableModel tabla = new DefaultTableModel();
                 tabla = proveedor.leer();
                 for (int t=0;t<tabla.getRowCount();t++){
                 out.println("<tr data-id" + tabla.getValueAt(t, 0) + ">");
                 out.println("<td>"+ tabla.getValueAt(t, 0) + "</td>");
                 out.println("<td>"+ tabla.getValueAt(t, 1) + "</td>");  
                 out.println("<td>"+ tabla.getValueAt(t, 2) + "</td>");
                 out.println("<td>"+ tabla.getValueAt(t, 3) + "</td>");
                 out.println("<td>"+ tabla.getValueAt(t, 4) + "</td>");
                 out.println("</tr>");
                }
                %>
            </tbody>
        </table>
        
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script type="text/javascript">
            function limpiar(){
                $("#txt_id").val(0);
                $("#txt_proveedor").val('');
                $("#txt_nit").val('');
                $("#txt_direccion").val('');
                $("#txt_telefono").val('');

            }
            
            $('#tbl_proveedores').on('click','tr td',function(evt){
               var target,id,proveedor,nit,direccion,telefono;
               target = $(event.target);
               id = target.parent().data('id');
               id = target.parent("tr").find("td").eq(0).html();
               proveedor = target.parent("tr").find("td").eq(1).html();
               nit = target.parent("tr").find("td").eq(2).html();
               direccion = target.parent("tr").find("td").eq(3).html();
               telefono = target.parent("tr").find("td").eq(4).html();

               $("#txt_id").val(id);
               $("#txt_proveedor").val(proveedor);
               $("#txt_nit").val(nit);
               $("#txt_direccion").val(direccion);
               $("#txt_telefono").val(telefono);
               $("#modal_proveedor").modal('show');
            });
        </script>
    </body>
</html>
