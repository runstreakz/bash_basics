#include <iostream>

#include <unistd.h>

#include <fcntl.h>

#include <sys/stat.h>

#include <sys/types.h>

#include <dirent.h>

#include <cstring>



void demonstrate_file_operations() {

    // Создание и запись в файл

    int fd = open("for_sys_calls.txt", O_CREAT | O_RDWR, 0644);


    if (fd != -1) {

        write(fd, "Test data", 9);

        // lseek() - перемещает указатель позиции в файле

        // SEEK_SET - отсчет от начала файла

        lseek(fd, 0, SEEK_SET);

        char buffer[100];

        // read() - чтение из файла

        ssize_t bytes_read = read(fd, buffer, sizeof(buffer) - 1);

        buffer[bytes_read] = '\0';

        std::cout << "Прочитано: " << buffer << std::endl;

        close(fd);

    }


    // Работа с метаданными файлов

    struct stat file_info;

    if (stat("for_sys_calls.txt", &file_info) == 0) {

        std::cout << "Размер файла: " << file_info.st_size << " байт" << std::endl;

        std::cout << "Владелец: " << file_info.st_uid << std::endl;

        std::cout << "Права доступа: " << std::oct << file_info.st_mode << std::dec << std::endl;

    }


    // Работа с каталогами

    DIR* dir = opendir(".");

    if (dir) {

        struct dirent* entry;

        std::cout << "Файлы в текущем каталоге:" << std::endl;

        while ((entry = readdir(dir)) != nullptr) {

            std::cout << "  " << entry->d_name << std::endl;

        }

        closedir(dir);

    }

}


int main() {

    demonstrate_file_operations();

    return 0;

}
