Message-ID: <423B432C.5080805@geeksrus.ca>
From: Don Murray <asterisk@geeksrus.ca>
MIME-Version: 1.0
Subject: Compiling 32-bit raw1394 app on a 64-bit linux
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 18 13:08:38 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello... first, my apologies for posting this question without lurking 
on the list very long.  I have scanned the last several months of 
posting subject-lines in the archives and couldn't find anything that 
answered my question but hopefully this isn't a problem that you've all 
heard a million times.


Ok - the problem is I want to compile a 32-bit app on a 64-bit Linux box 
because I need to link with certain 32-bit libraries that I can't 
compile for 64-bit.  I can compile a simple program with the processing 
libraries in 32-bit mode easily and everything works fine, simply by 
including a "-m32" flag in both the CFLAGS and the LDFLAGS.


The problem is that I can compile a 32-bit app to run that uses raw1394 
handles but it always fails to create a handle.  I have both the 32 and 
64-bit libs installed... I would guess this is a problem between the 
32-bit libraw1394 and the 64-bit kernel module, but I thought I would ask.

Its a Fedora Core 3 x86-64 "out of the box" installation.

Appended below is:

1) the source I am using to test (a really short program)
2) the makefile
3) the result for testlibraw (64 bit)
4) installed 1394 rpm list
5) results of 64-bit compile, run, ldd
6) results of 32-bit compile, run, ldd

The short answer is that the 32-bit app cannot successfully call 
'raw1394_new_handle()'.

If anyone has any ideas about this problem I would really appreciate it.
(And I hope this is the right list for the question).

Thanks,
Don


# source code - testraw.cpp

#include <cstdio>
#include <cstdlib>
#include <unistd.h>
#include <libraw1394/raw1394.h>


static raw1394handle_t
make_handle( void )
{
   struct raw1394_portinfo pinfo;
   raw1394handle_t         handle;

   // allow for more than 1 controller card (will only use the first one 
however)
   // add debug trace messages
   int get_port_status,
       set_port_status,
       get_nodecount_status ;

   if( ( ( handle = raw1394_new_handle() ) != 0 ) &&
       ( ( get_port_status = raw1394_get_port_info( handle, &pinfo, 1 ) 
) > 0 ) &&
       ( ( set_port_status = raw1394_set_port( handle, 0 ) ) >= 0 ) &&
       ( ( get_nodecount_status = raw1394_get_nodecount( handle ) ) > 0 ) )
   {
      printf( "All calls worked\n" );
   }
   else
   {
      printf( "Some calls failed\n" );
   }
   if( handle )
   {
      fprintf( stderr,
               "make_handle : \n"
               "raw1394_new_handle => %lx,\n"
               "raw1394_get_port_info => %d,\n"
               "raw1394_set_port => %d, \n"
               "raw1394_get_nodecount => %d \n",
               (unsigned long) handle,
               get_port_status,
               set_port_status,
               get_nodecount_status );
      raw1394_destroy_handle( handle );
   }
   else
   {
      fprintf( stderr, "raw1394_new_handle => %lx,\n", (unsigned long) 
handle );   }
   return 0;
}

int
main( int argc, char** argv )
{

   make_handle();
}

# Makefile


# compilation flags
CPPFLAGS += -I.
CPPFLAGS += -Wall -g
#CPPFLAGS += -Wall -O3
CXXFLAGS        += -m32
LDFLAGS         += -m32

#
# libraries needed by the test drivers if any
#
LIBS    += -lraw1394

EXEC1NAME       = testraw
EXEC1SRC        = $(EXEC1NAME).cpp
EXEC1          = $(EXEC1NAME)
EXECS           = $(EXEC1)

# Default build : test driver in local directory
all:    bin

bin: $(EXECS)

$(EXEC1): $(EXEC1SRC:%.cpp=%.o)
        $(CXX) $(LDFLAGS) -o $@ $^ $(LIBS)

%.o:%.cpp
        g++ -c $(CXXFLAGS) $(CPPFLAGS) $*.cpp

clean:
        rm -f *~ *.o *.d bin



# testlibraw for reference - this is the 64 bit version of course
princealbert:work2/donm/linux64/test>> testlibraw
successfully got handle
current generation number: 2
2 card(s) found
  nodes on bus:  2, card name: ohci1394
  nodes on bus:  1, card name: ohci1394
using first card found: 2 nodes on bus, local ID is 1, IRM is 1

doing transactions with custom tag handler
trying to send read request to node 0... completed with value 0x541b239d
trying to send read request to node 1... completed with value 0x4c672b9d

using standard tag handler and synchronous calls
trying to read from node 0... completed with value 0xe17a2b9d
trying to read from node 1... completed with value 0x8360319d

testing FCP monitoring on local node
got fcp command from node 1 of 8 bytes: 01 23 45 67 89 ab cd ef
got fcp response from node 1 of 8 bytes: 01 23 45 67 89 ab cd ef
testing config rom stuff
get_config_rom returned 0, romsize 64, rom_version 7
here are the first 10 quadlets:
0. quadlet: 0xe10b0404
1. quadlet: 0x34393331
2. quadlet: 0x33b264e0
3. quadlet: 0xc5500060
4. quadlet: 0xc5c70000
5. quadlet: 0x73c10300
6. quadlet: 0x50006003
7. quadlet: 0x02000081
8. quadlet: 0xc083000c
9. quadlet: 0x2a2c0600
update_config_rom returned 0

polling for leftover messages

#version of linux - FC3 out of the box
princealbert:work2/donm/linux64/test>> uname -a
Linux princealbert 2.6.9-1.667 #1 Tue Nov 2 14:50:10 EST 2004 x86_64 
x86_64 x86_64 GNU/Linux

#installed RPMs - note that the reason why there are doubles is because 
one is
# for 64 bit and one is 32 bit
princealbert:work2/donm/linux64/test>> rpm -qa | grep 1394
libraw1394-0.10.1-3
libavc1394-0.4.1-3
libavc1394-0.4.1-3
libraw1394-devel-0.10.1-3
libraw1394-0.10.1-3
princealbert:work2/donm/linux64/test>> gcc --version
gcc (GCC) 3.4.2 20041017 (Red Hat 3.4.2-6.fc3)
Copyright (C) 2004 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PUR


# Start with 64-bit compile/run
princealbert:work2/donm/linux64/test>> make clean; make
rm -f *~ *.o *.d bin
g++ -c  -I. -Wall -g testraw.cpp
g++  -o testraw testraw.o -lraw1394

# run it
princealbert:work2/donm/linux64/test>> testraw
All calls worked
make_handle :
raw1394_new_handle => 501010,
raw1394_get_port_info => 2,
raw1394_set_port => 0,
raw1394_get_nodecount => 2
# looks good, found 2 nodes on the bus, which is correct

princealbert:work2/donm/linux64/test>> ldd testraw
        libraw1394.so.5 => /usr/lib64/libraw1394.so.5 (0x0000003b1cb00000)
        libstdc++.so.6 => /usr/lib64/libstdc++.so.6 (0x0000003b20c00000)
        libm.so.6 => /lib64/tls/libm.so.6 (0x0000003b1c900000)
        libgcc_s.so.1 => /lib64/libgcc_s.so.1 (0x0000003b20a00000)
        libc.so.6 => /lib64/tls/libc.so.6 (0x0000003b1c600000)
        /lib64/ld-linux-x86-64.so.2 (0x0000003b1c400000)

# edit Makefile to set the "-m32" compile and link flags
princealbert:work2/donm/linux64/test>> vi Makefile
# build 32 bit version
princealbert:work2/donm/linux64/test>> make clean; make
rm -f *~ *.o *.d bin
g++ -c -m32 -I. -Wall -g testraw.cpp
g++ -m32 -o testraw testraw.o -lraw1394

# run it and it fails :(
princealbert:work2/donm/linux64/test>> testraw
Some calls failed
raw1394_new_handle => 0,

# it is linking correctly as far as I can see
princealbert:work2/donm/linux64/test>> ldd testraw
        linux-gate.so.1 =>  (0xffffe000)
        libraw1394.so.5 => /usr/lib/libraw1394.so.5 (0xf7fd7000)
        libstdc++.so.6 => /usr/lib/libstdc++.so.6 (0x007d4000)
        libm.so.6 => /lib/tls/libm.so.6 (0x007a5000)
        libgcc_s.so.1 => /lib/libgcc_s.so.1 (0x007ca000)
        libc.so.6 => /lib/tls/libc.so.6 (0x00676000)
        /lib/ld-linux.so.2 (0x0065d000)




