

#include <iostream>


namespace hard {
    namespace var3 {
        

        class C {
        public:
            int mult = 1;
            int delimetr = 2;
            int field = 10;
            int expected_hash = 0x128E3FB7;
            bool check(const unsigned char* s) const {
                const unsigned char* buffer = s;
                const unsigned char* end = buffer + 16;
                uint32_t hash = 0x128E3FB7;

                for (const unsigned char* p = buffer; p < end && *p != 0; p++) {
                    int32_t byte_val = (int8_t)*p;

                    int64_t temp = (byte_val ^ hash) * this->mult;
                    temp -= this->field;
                    hash = temp % this->delimetr;
               
                }

                return (hash == this->expected_hash);
            }
        };
    }

    void check(bool access_granted) {
        if (access_granted) {
            puts("Access granted");
        }
        else {
            puts("Access denied");
            exit(-1);
        }
    }

    void func(hard::var3::C& c, const unsigned char* s) {
        bool result = false;
        if (c.mult == 0) {
            check(0);
        }

        if (c.field > 9) {
            result = c.check(s);
            check(result);
        }
        else {
            check(0);
        }

    }
}

namespace medium {
    namespace var6 {
        class C {
        public:
            long long field1 = 2;
            float field2 = 4.0;
            float field3 = 2.0;
        };
    }
    void check(bool access_granted) {
        if (access_granted) {
            puts("Access granted");
        }
        else {
            puts("Access denied");
            exit(-1);
        }
    }

    void func(var6:: C& c, double dbvalue, float ftvalue) {
        if (dbvalue == 0) {
            check(0);
        }

        if ((c.field2 / c.field1) == c.field3) {
            bool dbbit = std::signbit(dbvalue);
            bool ftbit = std::signbit(ftvalue);
            bool result = dbbit ^ ftbit;
            check(result);
        }
        else {
            check(0);
        }


    }
}







int main()
{
    hard::var3::C c;
    const unsigned char s[16] = "";
    hard::func(c, s);

    medium::var6::C cc;
    medium::func(cc, -2.0, 1.0);
}

