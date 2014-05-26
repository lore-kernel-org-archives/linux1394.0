From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 76921] New: raw1394_arm_register() fails on kernel 3.14.x
Date: Mon, 26 May 2014 13:15:48 +0000
Message-ID: <bug-76921-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=76921

            Bug ID: 76921
           Summary: raw1394_arm_register() fails on kernel 3.14.x
           Product: Drivers
           Version: 2.5
    Kernel Version: 3.14.3
          Hardware: x86-64
                OS: Linux
              Tree: Fedora
            Status: NEW
          Severity: normal
          Priority: P1
         Component: IEEE1394
          Assignee: drivers_ieee1394@kernel-bugs.osdl.org
          Reporter: Fabien.Spindler@inria.fr
        Regression: No

Created attachment 137411
  --> https://bugzilla.kernel.org/attachment.cgi?id=137411&action=edit
test_arm_register.c

Dear,

I have a device connected throw firewire to a computer running Linux (Fedora 20
or Ubuntu 14.04). I use raw1394_arm_register() to map an area starting at
0x100000000000LL.

When the kernel version is 3.13.x (tested with 3.13.0-24 ubuntu x86_64,
3.13.6-200-fc20.x86_64, 3.13.10-200-fc20.x86_64) raw1394_arm_register() is able
to register.

But with a kernel 3.14.x (tested on 3.14.3-200.fc20.x86_64,
3.14.4-200.fc20.x86_64) raw1394_arm_register() returns Device or resource busy.

Below I have attached a sample test.

On 3.14.x it produces the following output:

$ ./test_arm_register 
Start address: 0x1000000000
Number of board detected: 1
  nodes on bus:  2, card name: /dev/fw1
set port: 0
error allocation arm register: Device or resource busy
error num 0, 57005

I hope that a solution could be found to fix that issue.

Fabien

--- begin test_arm_register.c ---
#include <stdio.h>
#include <libraw1394/raw1394.h>

#define ADDR_HI    ((nodeaddr_t)0x10ULL)
#define ADDR_LO    ((nodeaddr_t)0x0ULL)

int main()
{
  raw1394handle_t handle = NULL;
  int number_of_1394cards;
  int stt;
  int i;

  nodeaddr_t addr = (ADDR_HI<<32) + ADDR_LO; 
  size_t length = 0x1000; 
  octlet_t pointer_to_handle = NULL;
  struct raw1394_portinfo ports_information[16];
  int port = 0;
  printf("Start address: 0x%lX\n", addr);

  handle = raw1394_new_handle();
  if (! handle) {
    perror("coundn't get handle");
    return -1;
  }

  number_of_1394cards = raw1394_get_port_info(handle, ports_information, 16);
  if (number_of_1394cards < 0) { 
    perror("no card detected");
    return -1;
  }

  printf("Number of board detected: %d\n", number_of_1394cards);  
  // Print all cards informations
  for (i = 0; i < number_of_1394cards; i++) {
    printf("  nodes on bus: %2d, card name: %s\n",
       ports_information[i].nodes,
       ports_information[i].name
       );
  }

  printf("set port: %d\n", port);
  if (raw1394_set_port(handle, port) < 0) {
    perror("couldn't set port");
    return -1;
  }

  stt = raw1394_arm_register(handle,
                 addr,
                 length,
                 NULL,
                 pointer_to_handle,
                 RAW1394_ARM_READ | RAW1394_ARM_WRITE,
                 RAW1394_ARM_READ | RAW1394_ARM_WRITE,
                 0
                 );

  if (stt < 0) {
    perror("error allocation arm register");
    raw1394_errcode_t error = raw1394_get_errcode (handle);
    printf("error num %d, %d\n", error, raw1394_errcode_to_errno(error) );
    return -1;
  }

  printf("arm register successfully allocated\n");

  return 0;

}
--- end test_arm_register.c ---


--- begin Makefile ---
CC=gcc
CFLAGS=-g
LIBS=-lraw1394

all: test_arm_register

test_arm_register: test_arm_register.c
    $(CC) $(CFLAGS) $< -o $@ $(LIBS)

clean:
    rm -f test_arm_register
    rm *~
--- end Makefile ---

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



