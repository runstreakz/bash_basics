#include <iostream>

#include <unistd.h>

#include <fcntl.h>

#include <cstring>

#include <cerrno>



int main() {

    // Файловый дескриптор - целое число, представляющее открытый файл

    int file_descriptor;

    // open() - системный вызов для открытия/создания файла

    // Параметры:

    // "example.txt" - имя файла

    // O_CREAT | O_WRONLY - флаги:

    // O_CREAT - создать файл если не существует

    // O_WRONLY - открыть только для записи

    // 0644 - права доступа

    file_descriptor = open("for_files_descriptors.txt", O_CREAT | O_WRONLY, 0644);


    if (file_descriptor == -1) {

        // errno - глобальная переменная, содержащая код ошибки

        // strerror - преобразует код ошибки в читаемое сообщение

       std::cerr << "Ошибка открытия файла: " << strerror(errno) << std::endl;

        return 1;

    }


    const char* message = "Hello, File Descriptors!\n";


    // write() - системный вызов для записи в файл

    // Параметры:

    // file_descriptor - дескриптор файла

    // message - указатель на данные для записи

    // strlen(message) - количество байт для записи

    ssize_t bytes_written = write(file_descriptor, message, strlen(message));


    if (bytes_written == -1) {

        std::cerr << "Ошибка записи: " << strerror(errno) << std::endl;

    }

    // close() - закрывает файловый дескриптор

    close(file_descriptor);


    return 0;

}
