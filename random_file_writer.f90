program random_file_writer
    implicit none
    character(len=100) :: input_filename, output_filename
    character(len=1000) :: line
    integer :: input_unit, output_unit, io_status, i
    real :: random_val

    ! Solicitar el nombre del archivo de entrada
    write(*,*) 'Introduzca el nombre del archivo de entrada:'
    read(*,'(A)') input_filename

    ! Abrir archivo de entrada
    open(newunit=input_unit, file=trim(input_filename), status='old', iostat=io_status)
    if (io_status /= 0) then
        write(*,*) 'Error: No se pudo abrir el archivo de entrada.'
        stop
    end if

    ! Generar un nombre de archivo de salida aleatorio
    call random_number(random_val)
    write(output_filename, '(A,I0,A)') 'output_', int(random_val*1000000), '.txt'

    ! Abrir archivo de salida
    open(newunit=output_unit, file=trim(output_filename), status='replace', iostat=io_status)
    if (io_status /= 0) then
        write(*,*) 'Error: No se pudo crear el archivo de salida.'
        close(input_unit)
        stop
    end if

    ! Leer del archivo de entrada y escribir en el archivo de salida
    do
        read(input_unit, '(A)', iostat=io_status) line
        if (io_status /= 0) exit  ! Fin del archivo o error
        write(output_unit, '(A)') trim(line)
    end do

    ! Cerrar archivos
    close(input_unit)
    close(output_unit)

    ! Confirmar nombre del archivo generado
    write(*,*) 'Datos guardados en: ', trim(output_filename)

end program random_file_writer