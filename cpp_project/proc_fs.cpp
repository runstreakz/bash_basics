#include <iostream>

#include <fstream>

#include <sstream>

#include <string>

#include <unistd.h> // для getpid()

void read_proc_filesystem() {

    // /proc - виртуальная файловая система

    // Содержит информацию о процессах и системе

    // Чтение информации о процессоре

    std::ifstream cpuinfo("/proc/cpuinfo");

    std::string line;

    std::cout << "Информация о процессоре:" << std::endl;

    for (int i = 0; i < 5 && getline(cpuinfo, line); i++) {

        std::cout << line << std::endl;

    }

    // Чтение информации о памяти

    std::ifstream meminfo("/proc/meminfo");

    std::cout << "\nИнформация о памяти:" << std::endl;

    for (int i = 0; i < 3 && getline(meminfo, line); i++) {

        std::cout << line << std::endl;

    }

    // Чтение информации о текущем процессе

    std::string pid = std::to_string(getpid());

    std::string stat_path = "/proc/" + pid + "/stat";

    std::ifstream proc_stat(stat_path);

    if (proc_stat) {

        std::cout << "\nИнформация о процессе " << pid << ":" << std::endl;

        getline(proc_stat, line);

        std::cout << line << std::endl;

    }

}


int main() {

    read_proc_filesystem();

    return 0;

}
