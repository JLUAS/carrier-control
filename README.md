function startupFcn(app)
           % Carpeta, hay que poner la que usaremos
           folder = 'C:\Users\Pablo\Downloads\Quinto Sem';
           % Lista de archivos
           filesXLSX = dir(fullfile(folder, '*.xlsx'));
           filesTXT  = dir(fullfile(folder, '*.txt'));
           
           allFiles = [{filesXLSX.name}, {filesTXT.name}];
      
           if isempty(allFiles)
               allFiles = {'No hay archivos'};
           end
      
           app.FileDropDown.Items = allFiles;
       end

function FileDropDownValueChanged(app, event)
           value = app.FileDropDown.Value;
         
           % Inicializamos las variables por si no entra a ningún case
           file = 0;
           path = '';
           switch value
               case 'Archivo Excel (.xlsx)'
                   [file, path] = uigetfile('*.xlsx', 'Selecciona un archivo Excel');
               case 'Archivo Texto (.txt)'
                   [file, path] = uigetfile('*.txt', 'Selecciona un archivo de texto');
           end
           if isequal(file,0)
               disp('El usuario canceló la selección');
           else
               disp(['Archivo seleccionado: ', fullfile(path,file)]);
           end
       end
   end
