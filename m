From: Jose Sanchez <joseos@okstate.edu>
Subject: Re: Programming using the firewire interface
Message-id: <3EA18F3D.4090603@okstate.edu>
MIME-version: 1.0
Content-type: MULTIPART/MIXED; BOUNDARY="Boundary_(ID_p5RYA6orayojuB0czuxjDA)"
References: <3EA0D92C.1050800@okstate.edu> <1050749731.407.2.camel@hobbes>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 19 09:03:14 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

--Boundary_(ID_p5RYA6orayojuB0czuxjDA)
Content-type: text/plain; format=flowed; charset=us-ascii
Content-transfer-encoding: 7bit

Hi Damien, I tried to install the libdc1394 library in my SUSE Box 8.1 
and I got a bunch of errors I attached the files to this mail.

I hope you could help me.

Jose

Damien Douxchamps wrote:

>Hi Jose,
>
>Check the examples/ directory of libdc1394. (libdc1394 is the camera
>control library, www.sf.net/projects/libdc1394). Your cameras should be
>compatible with the IIDC protocol to use the lib. Check this link for
>compatible cams:
>
>http://www.tele.ucl.ac.be/PEOPLE/DOUXCHAMPS/ieee1394/cameras/
>
>Damien 
>
>On Sat, 2003-04-19 at 07:05, Jose wrote:
>  
>
>>Hi,
>>
>>I want to develop a stereovision system using the firewire interface of 
>>my linux Box (SUSE 8.1), could someone tell me where could I found some 
>>references on how to use the firewire (programming) to acquire images 
>>from the cameras, etc.
>>
>>I would appreciate any suggestion.
>>
>>Thanks
>>
>>Jose
>>
>>
>>
>>-------------------------------------------------------
>>This sf.net email is sponsored by:ThinkGeek
>>Welcome to geek heaven.
>>http://thinkgeek.com/sf
>>_______________________________________________
>>mailing list linux1394-devel@lists.sourceforge.net
>>https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>>
>>    
>>
>
>  
>


--Boundary_(ID_p5RYA6orayojuB0czuxjDA)
Content-type: text/plain; CHARSET=US-ASCII; name=config.txt
Content-transfer-encoding: 7bit
Content-disposition: inline; filename=config.txt

loading cache ./config.cache
checking for a BSD compatible install... (cached) /usr/bin/install -c
checking whether build environment is sane... yes
checking whether make sets ${MAKE}... (cached) yes
checking for working aclocal... found
checking for working autoconf... found
checking for working automake... found
checking for working autoheader... found
checking for working makeinfo... found
checking for gcc... (cached) gcc
checking whether the C compiler (gcc  ) works... yes
checking whether the C compiler (gcc  ) is a cross-compiler... no
checking whether we are using GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for Cygwin environment... (cached) no
checking for mingw32 environment... (cached) no
checking how to run the C preprocessor... (cached) gcc -E
checking host system type... i686-pc-linux-gnu
checking build system type... i686-pc-linux-gnu
checking for ld used by GCC... (cached) /usr/i486-suse-linux/bin/ld
checking if the linker (/usr/i486-suse-linux/bin/ld) is GNU ld... (cached) yes
checking for /usr/i486-suse-linux/bin/ld option to reload object files... (cached) -r
checking for BSD-compatible nm... (cached) /usr/bin/nm -B
checking whether ln -s works... (cached) yes
checking how to recognise dependant libraries... (cached) pass_all
checking for object suffix... (cached) o
checking for executable suffix... (cached) no
checking command to parse /usr/bin/nm -B output... (cached) ok
checking for dlfcn.h... (cached) yes
checking for ranlib... (cached) ranlib
checking for strip... (cached) strip
checking for objdir... .libs
checking for gcc option to produce PIC... (cached)    -fPIC
checking if gcc PIC flag    -fPIC works... (cached) yes
checking if gcc static flag -static works... (cached) yes
checking if gcc supports -c -o file.o... (cached) yes
checking if gcc supports -c -o file.lo... (cached) yes
checking if gcc supports -fno-rtti -fno-exceptions... yes
checking whether the linker (/usr/i486-suse-linux/bin/ld) supports shared libraries... yes
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking dynamic linker characteristics... GNU/Linux ld.so
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... yes
checking whether -lc should be explicitly linked in... (cached) no
creating libtool
checking for raw1394_new_handle in -lraw1394... (cached) yes
checking for ANSI C header files... (cached) yes
checking for fcntl.h... (cached) yes
checking for sys/ioctl.h... (cached) yes
checking for unistd.h... (cached) yes
checking for size_t... (cached) yes
checking for stdlib.h... (cached) yes
checking for unistd.h... (cached) yes
checking for sys/stat.h... (cached) yes
checking for sys/types.h... (cached) yes
checking for getpagesize... (cached) yes
checking for working mmap... (cached) yes
updating cache ./config.cache
creating ./config.status
creating Makefile
creating libdc1394/Makefile
creating examples/Makefile
creating config.h
config.h is unchanged

--Boundary_(ID_p5RYA6orayojuB0czuxjDA)
Content-type: text/plain; CHARSET=US-ASCII; name=make_error.txt
Content-transfer-encoding: 7bit
Content-disposition: inline; filename=make_error.txt

make  all-recursive
make[1]: Entering directory `/home/jose/Documents/libdc1394-0.9.1'
Making all in libdc1394
make[2]: Entering directory `/home/jose/Documents/libdc1394-0.9.1/libdc1394'
/bin/sh ../libtool --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I..     -g -O2 -Wall -Wunused -c dc1394_control.c
mkdir .libs
gcc -DHAVE_CONFIG_H -I. -I. -I.. -g -O2 -Wall -Wunused -c dc1394_control.c     -fPIC -DPIC -o .libs/dc1394_control.lo
In file included from dc1394_control.c:52:
dc1394_control.h:28:32: libraw1394/raw1394.h: No such file or directory
In file included from dc1394_control.c:52:
dc1394_control.h:221: parse error before "raw1394handle_t"
dc1394_control.h:221: warning: no semicolon at end of struct or union
dc1394_control.h:222: warning: type defaults to `int' in declaration of `id'
dc1394_control.h:222: warning: data definition has no type or storage class
dc1394_control.h:223: parse error before "ccr_offset"
dc1394_control.h:223: warning: type defaults to `int' in declaration of `ccr_offset'
dc1394_control.h:223: warning: data definition has no type or storage class
dc1394_control.h:227: parse error before '}' token
dc1394_control.h:227: warning: type defaults to `int' in declaration of `dc1394_camerainfo'
dc1394_control.h:227: warning: data definition has no type or storage class
dc1394_control.h:231: parse error before "nodeid_t"
dc1394_control.h:231: warning: no semicolon at end of struct or union
dc1394_control.h:251: parse error before '}' token
dc1394_control.h:251: warning: type defaults to `int' in declaration of `dc1394_cameracapture'
dc1394_control.h:251: warning: data definition has no type or storage class
dc1394_control.h:318: parse error before "handle"
dc1394_control.h:328: parse error before "handle"
dc1394_control.h:338: parse error before "handle"
dc1394_control.h:369: parse error before "dc1394_create_handle"
dc1394_control.h:369: warning: type defaults to `int' in declaration of `dc1394_create_handle'
dc1394_control.h:369: warning: data definition has no type or storage class
dc1394_control.h:377: parse error before "handle"
dc1394_control.h:392: parse error before '*' token
dc1394_control.h:393: parse error before "handle"
dc1394_control.h:394: warning: type defaults to `int' in declaration of `dc1394_get_camera_nodes'
dc1394_control.h:394: warning: data definition has no type or storage class
dc1394_control.h:412: parse error before '*' token
dc1394_control.h:413: parse error before "handle"
dc1394_control.h:415: warning: type defaults to `int' in declaration of `dc1394_get_sorted_camera_nodes'
dc1394_control.h:415: warning: data definition has no type or storage class
dc1394_control.h:420: parse error before "handle"
dc1394_control.h:425: parse error before "handle"
dc1394_control.h:429: parse error before "handle"
dc1394_control.h:433: parse error before '*' token
dc1394_control.h:436: parse error before "handle"
dc1394_control.h:442: parse error before "handle"
dc1394_control.h:445: parse error before "handle"
dc1394_control.h:448: parse error before "handle"
dc1394_control.h:452: parse error before "handle"
dc1394_control.h:455: parse error before "handle"
dc1394_control.h:458: parse error before "handle"
dc1394_control.h:461: parse error before "handle"
dc1394_control.h:464: parse error before "handle"
dc1394_control.h:470: parse error before "handle"
dc1394_control.h:473: parse error before "handle"
dc1394_control.h:476: parse error before "handle"
dc1394_control.h:479: parse error before "handle"
dc1394_control.h:482: parse error before "handle"
dc1394_control.h:485: parse error before "handle"
dc1394_control.h:488: parse error before "handle"
dc1394_control.h:491: parse error before "handle"
dc1394_control.h:497: parse error before "handle"
dc1394_control.h:499: parse error before "handle"
dc1394_control.h:504: parse error before "handle"
dc1394_control.h:506: parse error before "handle"
dc1394_control.h:508: parse error before "handle"
dc1394_control.h:514: parse error before "handle"
dc1394_control.h:516: parse error before "handle"
dc1394_control.h:521: parse error before "handle"
dc1394_control.h:524: parse error before "handle"
dc1394_control.h:529: parse error before "handle"
dc1394_control.h:532: parse error before "handle"
dc1394_control.h:535: parse error before "handle"
dc1394_control.h:538: parse error before "handle"
dc1394_control.h:541: parse error before "handle"
dc1394_control.h:544: parse error before "handle"
dc1394_control.h:547: parse error before "handle"
dc1394_control.h:550: parse error before "handle"
dc1394_control.h:553: parse error before "handle"
dc1394_control.h:556: parse error before "handle"
dc1394_control.h:559: parse error before "handle"
dc1394_control.h:562: parse error before "handle"
dc1394_control.h:565: parse error before "handle"
dc1394_control.h:568: parse error before "handle"
dc1394_control.h:571: parse error before "handle"
dc1394_control.h:574: parse error before "handle"
dc1394_control.h:577: parse error before "handle"
dc1394_control.h:580: parse error before "handle"
dc1394_control.h:583: parse error before "handle"
dc1394_control.h:586: parse error before "handle"
dc1394_control.h:589: parse error before "handle"
dc1394_control.h:592: parse error before "handle"
dc1394_control.h:595: parse error before "handle"
dc1394_control.h:599: parse error before "handle"
dc1394_control.h:602: parse error before "handle"
dc1394_control.h:605: parse error before "handle"
dc1394_control.h:608: parse error before "handle"
dc1394_control.h:611: parse error before "handle"
dc1394_control.h:614: parse error before "handle"
dc1394_control.h:617: parse error before "handle"
dc1394_control.h:620: parse error before "handle"
dc1394_control.h:623: parse error before "handle"
dc1394_control.h:626: parse error before "handle"
dc1394_control.h:629: parse error before "handle"
dc1394_control.h:632: parse error before "handle"
dc1394_control.h:635: parse error before "handle"
dc1394_control.h:638: parse error before "handle"
dc1394_control.h:641: parse error before "handle"
dc1394_control.h:648: parse error before "handle"
dc1394_control.h:652: parse error before "handle"
dc1394_control.h:658: parse error before "handle"
dc1394_control.h:661: parse error before "handle"
dc1394_control.h:664: parse error before "handle"
dc1394_control.h:667: parse error before "handle"
dc1394_control.h:670: parse error before "handle"
dc1394_control.h:673: parse error before "handle"
dc1394_control.h:676: parse error before "handle"
dc1394_control.h:679: parse error before "handle"
dc1394_control.h:683: parse error before "handle"
dc1394_control.h:686: parse error before "handle"
dc1394_control.h:689: parse error before "handle"
dc1394_control.h:692: parse error before "handle"
dc1394_control.h:696: parse error before "handle"
dc1394_control.h:699: parse error before "handle"
dc1394_control.h:718: parse error before "handle"
dc1394_control.h:733: parse error before "handle"
dc1394_control.h:742: parse error before "handle"
dc1394_control.h:751: parse error before '*' token
dc1394_control.h:762: parse error before '*' token
dc1394_control.h:771: parse error before '*' token
dc1394_control.h:796: parse error before "handle"
dc1394_control.h:807: parse error before "handle"
dc1394_control.h:816: parse error before "handle"
dc1394_control.h:830: parse error before "handle"
dc1394_control.h:840: parse error before "handle"
dc1394_control.h:844: parse error before "handle"
dc1394_control.h:848: parse error before "handle"
dc1394_control.h:852: parse error before "handle"
dc1394_control.h:856: parse error before "handle"
dc1394_control.h:859: parse error before "handle"
dc1394_control.h:868: parse error before "handle"
dc1394_control.h:872: parse error before "handle"
dc1394_control.h:876: parse error before "handle"
dc1394_control.h:880: parse error before "handle"
dc1394_control.h:884: parse error before "handle"
dc1394_control.h:923: parse error before "handle"
dc1394_control.h:965: parse error before "handle"
dc1394_control.h:975: parse error before "handle"
dc1394_control.h:981: parse error before "handle"
dc1394_control.h:987: parse error before "handle"
dc1394_control.h:993: parse error before "handle"
dc1394_control.h:998: parse error before "handle"
dc1394_control.h:1002: parse error before "handle"
dc1394_control.h:1006: parse error before "handle"
dc1394_control.h:1010: parse error before "handle"
dc1394_control.h:1014: parse error before "handle"
dc1394_control.h:1019: parse error before "handle"
dc1394_control.h:1024: parse error before "handle"
dc1394_control.h:1029: parse error before "handle"
dc1394_control.h:1034: parse error before "handle"
dc1394_control.h:1038: parse error before "handle"
dc1394_control.h:1043: parse error before "handle"
dc1394_control.h:1050: parse error before "handle"
dc1394_control.h:1054: parse error before "handle"
dc1394_control.h:1059: parse error before "handle"
dc1394_control.h:1064: parse error before "handle"
dc1394_control.h:1069: parse error before "handle"
dc1394_control.h:1080: parse error before "handle"
dc1394_control.h:1085: parse error before "handle"
dc1394_control.h:1089: parse error before "handle"
dc1394_control.h:1093: parse error before "handle"
dc1394_control.h:1097: parse error before "handle"
dc1394_control.h:1101: parse error before "handle"
In file included from dc1394_control.c:53:
dc1394_internal.h:26:32: libraw1394/raw1394.h: No such file or directory
In file included from dc1394_control.c:53:
dc1394_internal.h:55: parse error before "handle"
dc1394_internal.h:60: parse error before "dc1394_cameracapture"
dc1394_control.c:481: parse error before "handle"
dc1394_control.c: In function `GetCameraROMValue':
dc1394_control.c:488: warning: implicit declaration of function `raw1394_read'
dc1394_control.c:488: `handle' undeclared (first use in this function)
dc1394_control.c:488: (Each undeclared identifier is reported only once
dc1394_control.c:488: for each function it appears in.)
dc1394_control.c:488: `node' undeclared (first use in this function)
dc1394_control.c:488: `offset' undeclared (first use in this function)
dc1394_control.c:489: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:531: parse error before "handle"
dc1394_control.c: In function `GetCameraControlRegister':
dc1394_control.c:539: `handle' undeclared (first use in this function)
dc1394_control.c:539: `node' undeclared (first use in this function)
dc1394_control.c:539: `offset' undeclared (first use in this function)
dc1394_control.c:540: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:582: parse error before "handle"
dc1394_control.c: In function `SetCameraControlRegister':
dc1394_control.c:588: `value' undeclared (first use in this function)
dc1394_control.c:593: warning: implicit declaration of function `raw1394_write'
dc1394_control.c:593: `handle' undeclared (first use in this function)
dc1394_control.c:593: `node' undeclared (first use in this function)
dc1394_control.c:593: `offset' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:629: parse error before "value"
dc1394_control.c: In function `IsFeatureBitSet':
dc1394_control.c:632: `feature' undeclared (first use in this function)
dc1394_control.c:647: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:651: parse error before "handle"
dc1394_control.c: In function `SetFeatureValue':
dc1394_control.c:654: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:654: parse error before "curval"
dc1394_control.c:655: `octlet_t' undeclared (first use in this function)
dc1394_control.c:658: `feature' undeclared (first use in this function)
dc1394_control.c:658: `offset' undeclared (first use in this function)
dc1394_control.c:660: `handle' undeclared (first use in this function)
dc1394_control.c:660: `node' undeclared (first use in this function)
dc1394_control.c:660: `curval' undeclared (first use in this function)
dc1394_control.c:667: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:672: parse error before "handle"
dc1394_control.c: In function `GetFeatureValue':
dc1394_control.c:675: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:675: parse error before "quadval"
dc1394_control.c:676: `octlet_t' undeclared (first use in this function)
dc1394_control.c:679: `feature' undeclared (first use in this function)
dc1394_control.c:679: `offset' undeclared (first use in this function)
dc1394_control.c:681: `handle' undeclared (first use in this function)
dc1394_control.c:681: `node' undeclared (first use in this function)
dc1394_control.c:681: `quadval' undeclared (first use in this function)
dc1394_control.c:683: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:693: parse error before '*' token
dc1394_control.c:694: parse error before "handle"
dc1394_control.c:696: warning: return type defaults to `int'
dc1394_control.c: In function `dc1394_get_camera_nodes':
dc1394_control.c:697: `nodeid_t' undeclared (first use in this function)
dc1394_control.c:697: `nodes' undeclared (first use in this function)
dc1394_control.c:701: parse error before "caminfo"
dc1394_control.c:703: warning: implicit declaration of function `raw1394_get_nodecount'
dc1394_control.c:703: `handle' undeclared (first use in this function)
dc1394_control.c:704: `numCameras' undeclared (first use in this function)
dc1394_control.c:708: parse error before ')' token
dc1394_control.c:724: `showCameras' undeclared (first use in this function)
dc1394_control.c:727: `caminfo' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:762: parse error before '*' token
dc1394_control.c:763: parse error before "handle"
dc1394_control.c:766: warning: return type defaults to `int'
dc1394_control.c: In function `dc1394_get_sorted_camera_nodes':
dc1394_control.c:769: `nodeid_t' undeclared (first use in this function)
dc1394_control.c:769: `nodes' undeclared (first use in this function)
dc1394_control.c:770: parse error before "caminfo"
dc1394_control.c:772: `numCameras' undeclared (first use in this function)
dc1394_control.c:773: `handle' undeclared (first use in this function)
dc1394_control.c:777: parse error before ')' token
dc1394_control.c:784: `numIds' undeclared (first use in this function)
dc1394_control.c:793: `caminfo' undeclared (first use in this function)
dc1394_control.c:795: `showCameras' undeclared (first use in this function)
dc1394_control.c:803: `ids' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:844: parse error before "dc1394_create_handle"
dc1394_control.c:845: warning: return type defaults to `int'
dc1394_control.c: In function `dc1394_create_handle':
dc1394_control.c:846: `raw1394handle_t' undeclared (first use in this function)
dc1394_control.c:846: parse error before "handle"
dc1394_control.c:852: `handle' undeclared (first use in this function)
dc1394_control.c:852: warning: implicit declaration of function `raw1394_new_handle'
dc1394_control.c:856: warning: return makes integer from pointer without a cast
dc1394_control.c:859: warning: implicit declaration of function `raw1394_set_port'
dc1394_control.c:863: warning: implicit declaration of function `raw1394_destroy_handle'
dc1394_control.c:866: warning: return makes integer from pointer without a cast
dc1394_control.c:870: warning: implicit declaration of function `raw1394_set_userdata'
dc1394_control.c: At top level:
dc1394_control.c:876: parse error before "handle"
dc1394_control.c: In function `dc1394_destroy_handle':
dc1394_control.c:880: warning: implicit declaration of function `raw1394_get_userdata'
dc1394_control.c:880: `handle' undeclared (first use in this function)
dc1394_control.c:880: warning: assignment makes pointer from integer without a cast
dc1394_control.c: At top level:
dc1394_control.c:890: parse error before "handle"
dc1394_control.c: In function `dc1394_is_camera':
dc1394_control.c:892: `octlet_t' undeclared (first use in this function)
dc1394_control.c:892: parse error before "offset"
dc1394_control.c:893: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:910: `handle' undeclared (first use in this function)
dc1394_control.c:910: `node' undeclared (first use in this function)
dc1394_control.c:910: `offset' undeclared (first use in this function)
dc1394_control.c:910: `quadval' undeclared (first use in this function)
dc1394_control.c:912: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:968: parse error before "handle"
dc1394_control.c: In function `dc1394_get_sw_version':
dc1394_control.c:970: `octlet_t' undeclared (first use in this function)
dc1394_control.c:970: parse error before "offset"
dc1394_control.c:971: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:974: `handle' undeclared (first use in this function)
dc1394_control.c:974: `node' undeclared (first use in this function)
dc1394_control.c:974: `offset' undeclared (first use in this function)
dc1394_control.c:974: `quadval' undeclared (first use in this function)
dc1394_control.c:976: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:995: parse error before '*' token
dc1394_control.c: In function `dc1394_print_camera_info':
dc1394_control.c:997: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:997: parse error before "value"
dc1394_control.c:999: `value' undeclared (first use in this function)
dc1394_control.c:999: `info' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1011: parse error before "handle"
dc1394_control.c: In function `dc1394_get_camera_info':
dc1394_control.c:1016: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:1016: parse error before "offset"
dc1394_control.c:1020: `handle' undeclared (first use in this function)
dc1394_control.c:1020: `node' undeclared (first use in this function)
dc1394_control.c:1033: `info' undeclared (first use in this function)
dc1394_control.c:1037: `value' undeclared (first use in this function)
dc1394_control.c:1050: `offset' undeclared (first use in this function)
dc1394_control.c:1061: `offset2' undeclared (first use in this function)
dc1394_control.c:1078: `octlet_t' undeclared (first use in this function)
dc1394_control.c:1078: parse error before "offset"
dc1394_control.c: At top level:
dc1394_control.c:1179: parse error before "handle"
dc1394_control.c: In function `dc1394_get_camera_misc_info':
dc1394_control.c:1182: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:1182: parse error before "value"
dc1394_control.c:1184: `handle' undeclared (first use in this function)
dc1394_control.c:1184: `node' undeclared (first use in this function)
dc1394_control.c:1185: `info' undeclared (first use in this function)
dc1394_control.c:1211: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1226: parse error before "handle"
dc1394_control.c: In function `dc1394_get_camera_feature_set':
dc1394_control.c:1233: `features' undeclared (first use in this function)
dc1394_control.c:1234: `handle' undeclared (first use in this function)
dc1394_control.c:1234: `node' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1247: parse error before "handle"
dc1394_control.c: In function `dc1394_get_camera_feature':
dc1394_control.c:1250: `octlet_t' undeclared (first use in this function)
dc1394_control.c:1250: parse error before "offset"
dc1394_control.c:1251: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:1254: `feature' undeclared (first use in this function)
dc1394_control.c:1256: `offset' undeclared (first use in this function)
dc1394_control.c:1258: `handle' undeclared (first use in this function)
dc1394_control.c:1258: `node' undeclared (first use in this function)
dc1394_control.c:1258: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1516: parse error before "handle"
dc1394_control.c: In function `dc1394_init_camera':
dc1394_control.c:1518: `handle' undeclared (first use in this function)
dc1394_control.c:1518: `node' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1524: parse error before "handle"
dc1394_control.c: In function `dc1394_query_supported_formats':
dc1394_control.c:1527: `handle' undeclared (first use in this function)
dc1394_control.c:1527: `node' undeclared (first use in this function)
dc1394_control.c:1528: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1533: parse error before "handle"
dc1394_control.c: In function `dc1394_query_supported_modes':
dc1394_control.c:1538: `format' undeclared (first use in this function)
dc1394_control.c:1544: `handle' undeclared (first use in this function)
dc1394_control.c:1544: `node' undeclared (first use in this function)
dc1394_control.c:1546: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1551: parse error before "handle"
dc1394_control.c: In function `dc1394_query_supported_framerates':
dc1394_control.c:1558: `format' undeclared (first use in this function)
dc1394_control.c:1578: `mode' undeclared (first use in this function)
dc1394_control.c:1585: `handle' undeclared (first use in this function)
dc1394_control.c:1585: `node' undeclared (first use in this function)
dc1394_control.c:1587: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1592: parse error before "handle"
dc1394_control.c: In function `dc1394_query_revision':
dc1394_control.c:1597: `mode' undeclared (first use in this function)
dc1394_control.c:1603: `handle' undeclared (first use in this function)
dc1394_control.c:1603: `node' undeclared (first use in this function)
dc1394_control.c:1605: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1610: parse error before "handle"
dc1394_control.c: In function `dc1394_query_basic_functionality':
dc1394_control.c:1613: `handle' undeclared (first use in this function)
dc1394_control.c:1613: `node' undeclared (first use in this function)
dc1394_control.c:1614: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1619: parse error before "handle"
dc1394_control.c: In function `dc1394_query_feature_control':
dc1394_control.c:1622: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:1622: parse error before "value"
dc1394_control.c:1623: `octlet_t' undeclared (first use in this function)
dc1394_control.c:1625: `feature' undeclared (first use in this function)
dc1394_control.c:1631: `offset' undeclared (first use in this function)
dc1394_control.c:1638: `handle' undeclared (first use in this function)
dc1394_control.c:1638: `node' undeclared (first use in this function)
dc1394_control.c:1638: `value' undeclared (first use in this function)
dc1394_control.c:1643: `availability' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1648: parse error before "handle"
dc1394_control.c: In function `dc1394_query_advanced_feature_offset':
dc1394_control.c:1651: `handle' undeclared (first use in this function)
dc1394_control.c:1651: `node' undeclared (first use in this function)
dc1394_control.c:1652: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1657: parse error before "handle"
dc1394_control.c: In function `dc1394_query_feature_characteristics':
dc1394_control.c:1660: `octlet_t' undeclared (first use in this function)
dc1394_control.c:1660: parse error before "offset"
dc1394_control.c:1663: `feature' undeclared (first use in this function)
dc1394_control.c:1663: `offset' undeclared (first use in this function)
dc1394_control.c:1664: `handle' undeclared (first use in this function)
dc1394_control.c:1664: `node' undeclared (first use in this function)
dc1394_control.c:1664: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1669: parse error before "handle"
dc1394_control.c: In function `dc1394_get_video_framerate':
dc1394_control.c:1672: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:1672: parse error before "value"
dc1394_control.c:1673: `handle' undeclared (first use in this function)
dc1394_control.c:1673: `node' undeclared (first use in this function)
dc1394_control.c:1674: `value' undeclared (first use in this function)
dc1394_control.c:1677: `framerate' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1684: parse error before "handle"
dc1394_control.c: In function `dc1394_set_video_framerate':
dc1394_control.c:1689: `framerate' undeclared (first use in this function)
dc1394_control.c:1693: `handle' undeclared (first use in this function)
dc1394_control.c:1693: `node' undeclared (first use in this function)
dc1394_control.c:1694: `quadlet_t' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1699: parse error before "handle"
dc1394_control.c: In function `dc1394_get_video_mode':
dc1394_control.c:1702: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:1702: parse error before "value"
dc1394_control.c:1706: `handle' undeclared (first use in this function)
dc1394_control.c:1706: `node' undeclared (first use in this function)
dc1394_control.c:1711: `value' undeclared (first use in this function)
dc1394_control.c:1717: `mode' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1742: parse error before "handle"
dc1394_control.c: In function `dc1394_set_video_mode':
dc1394_control.c:1747: `handle' undeclared (first use in this function)
dc1394_control.c:1747: `node' undeclared (first use in this function)
dc1394_control.c:1777: `mode' undeclared (first use in this function)
dc1394_control.c:1782: `quadlet_t' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1788: parse error before "handle"
dc1394_control.c: In function `dc1394_get_video_format':
dc1394_control.c:1791: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:1791: parse error before "value"
dc1394_control.c:1792: `handle' undeclared (first use in this function)
dc1394_control.c:1792: `node' undeclared (first use in this function)
dc1394_control.c:1793: `value' undeclared (first use in this function)
dc1394_control.c:1796: `format' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1803: parse error before "handle"
dc1394_control.c: In function `dc1394_set_video_format':
dc1394_control.c:1808: `format' undeclared (first use in this function)
dc1394_control.c:1812: `handle' undeclared (first use in this function)
dc1394_control.c:1812: `node' undeclared (first use in this function)
dc1394_control.c:1813: `quadlet_t' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1818: parse error before "handle"
dc1394_control.c: In function `dc1394_get_iso_channel_and_speed':
dc1394_control.c:1821: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:1821: parse error before "value"
dc1394_control.c:1822: `handle' undeclared (first use in this function)
dc1394_control.c:1822: `node' undeclared (first use in this function)
dc1394_control.c:1823: `value' undeclared (first use in this function)
dc1394_control.c:1824: invalid type argument of `unary *'
dc1394_control.c:1825: `speed' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1830: parse error before "handle"
dc1394_control.c: In function `dc1394_set_iso_channel_and_speed':
dc1394_control.c:1833: `handle' undeclared (first use in this function)
dc1394_control.c:1833: `node' undeclared (first use in this function)
dc1394_control.c:1834: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:1836: `speed' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1841: parse error before "handle"
dc1394_control.c: In function `dc1394_camera_on':
dc1394_control.c:1843: `handle' undeclared (first use in this function)
dc1394_control.c:1843: `node' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1849: parse error before "handle"
dc1394_control.c: In function `dc1394_camera_off':
dc1394_control.c:1851: `handle' undeclared (first use in this function)
dc1394_control.c:1851: `node' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1857: parse error before "handle"
dc1394_control.c: In function `dc1394_start_iso_transmission':
dc1394_control.c:1859: `handle' undeclared (first use in this function)
dc1394_control.c:1859: `node' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1865: parse error before "handle"
dc1394_control.c: In function `dc1394_stop_iso_transmission':
dc1394_control.c:1867: `handle' undeclared (first use in this function)
dc1394_control.c:1867: `node' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1873: parse error before "handle"
dc1394_control.c: In function `dc1394_get_iso_status':
dc1394_control.c:1877: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:1877: parse error before "value"
dc1394_control.c:1878: `handle' undeclared (first use in this function)
dc1394_control.c:1878: `node' undeclared (first use in this function)
dc1394_control.c:1878: `value' undeclared (first use in this function)
dc1394_control.c:1879: `is_on' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1884: parse error before "handle"
dc1394_control.c: In function `dc1394_set_one_shot':
dc1394_control.c:1886: `handle' undeclared (first use in this function)
dc1394_control.c:1886: `node' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1892: parse error before "handle"
dc1394_control.c: In function `dc1394_unset_one_shot':
dc1394_control.c:1894: `handle' undeclared (first use in this function)
dc1394_control.c:1894: `node' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1900: parse error before "handle"
dc1394_control.c: In function `dc1394_set_multi_shot':
dc1394_control.c:1903: `handle' undeclared (first use in this function)
dc1394_control.c:1903: `node' undeclared (first use in this function)
dc1394_control.c:1904: `numFrames' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1909: parse error before "handle"
dc1394_control.c: In function `dc1394_unset_multi_shot':
dc1394_control.c:1911: `handle' undeclared (first use in this function)
dc1394_control.c:1911: `node' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1915: parse error before "handle"
dc1394_control.c: In function `dc1394_get_brightness':
dc1394_control.c:1918: `handle' undeclared (first use in this function)
dc1394_control.c:1918: `node' undeclared (first use in this function)
dc1394_control.c:1918: `brightness' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1922: parse error before "handle"
dc1394_control.c: In function `dc1394_set_brightness':
dc1394_control.c:1925: `handle' undeclared (first use in this function)
dc1394_control.c:1925: `node' undeclared (first use in this function)
dc1394_control.c:1925: `brightness' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1929: parse error before "handle"
dc1394_control.c: In function `dc1394_get_exposure':
dc1394_control.c:1932: `handle' undeclared (first use in this function)
dc1394_control.c:1932: `node' undeclared (first use in this function)
dc1394_control.c:1932: `exposure' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1936: parse error before "handle"
dc1394_control.c: In function `dc1394_set_exposure':
dc1394_control.c:1939: `handle' undeclared (first use in this function)
dc1394_control.c:1939: `node' undeclared (first use in this function)
dc1394_control.c:1939: `exposure' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1943: parse error before "handle"
dc1394_control.c: In function `dc1394_get_sharpness':
dc1394_control.c:1946: `handle' undeclared (first use in this function)
dc1394_control.c:1946: `node' undeclared (first use in this function)
dc1394_control.c:1946: `sharpness' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1950: parse error before "handle"
dc1394_control.c: In function `dc1394_set_sharpness':
dc1394_control.c:1953: `handle' undeclared (first use in this function)
dc1394_control.c:1953: `node' undeclared (first use in this function)
dc1394_control.c:1953: `sharpness' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1957: parse error before "handle"
dc1394_control.c: In function `dc1394_get_white_balance':
dc1394_control.c:1960: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:1960: parse error before "value"
dc1394_control.c:1961: `handle' undeclared (first use in this function)
dc1394_control.c:1961: `node' undeclared (first use in this function)
dc1394_control.c:1962: `value' undeclared (first use in this function)
dc1394_control.c:1964: `u_b_value' undeclared (first use in this function)
dc1394_control.c:1965: `v_r_value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1970: parse error before "handle"
dc1394_control.c: In function `dc1394_set_white_balance':
dc1394_control.c:1974: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:1974: parse error before "curval"
dc1394_control.c:1976: `handle' undeclared (first use in this function)
dc1394_control.c:1976: `node' undeclared (first use in this function)
dc1394_control.c:1977: `curval' undeclared (first use in this function)
dc1394_control.c:1982: `u_b_value' undeclared (first use in this function)
dc1394_control.c:1983: `v_r_value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1990: parse error before "handle"
dc1394_control.c: In function `dc1394_get_hue':
dc1394_control.c:1993: `handle' undeclared (first use in this function)
dc1394_control.c:1993: `node' undeclared (first use in this function)
dc1394_control.c:1993: `hue' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:1997: parse error before "handle"
dc1394_control.c: In function `dc1394_set_hue':
dc1394_control.c:2000: `handle' undeclared (first use in this function)
dc1394_control.c:2000: `node' undeclared (first use in this function)
dc1394_control.c:2000: `hue' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2004: parse error before "handle"
dc1394_control.c: In function `dc1394_get_saturation':
dc1394_control.c:2007: `handle' undeclared (first use in this function)
dc1394_control.c:2007: `node' undeclared (first use in this function)
dc1394_control.c:2007: `saturation' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2011: parse error before "handle"
dc1394_control.c: In function `dc1394_set_saturation':
dc1394_control.c:2014: `handle' undeclared (first use in this function)
dc1394_control.c:2014: `node' undeclared (first use in this function)
dc1394_control.c:2014: `saturation' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2018: parse error before "handle"
dc1394_control.c: In function `dc1394_get_gamma':
dc1394_control.c:2021: `handle' undeclared (first use in this function)
dc1394_control.c:2021: `node' undeclared (first use in this function)
dc1394_control.c:2021: `gamma' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2025: parse error before "handle"
dc1394_control.c: In function `dc1394_set_gamma':
dc1394_control.c:2028: `handle' undeclared (first use in this function)
dc1394_control.c:2028: `node' undeclared (first use in this function)
dc1394_control.c:2028: `gamma' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2032: parse error before "handle"
dc1394_control.c: In function `dc1394_get_shutter':
dc1394_control.c:2035: `handle' undeclared (first use in this function)
dc1394_control.c:2035: `node' undeclared (first use in this function)
dc1394_control.c:2035: `shutter' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2039: parse error before "handle"
dc1394_control.c: In function `dc1394_set_shutter':
dc1394_control.c:2042: `handle' undeclared (first use in this function)
dc1394_control.c:2042: `node' undeclared (first use in this function)
dc1394_control.c:2042: `shutter' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2046: parse error before "handle"
dc1394_control.c: In function `dc1394_get_gain':
dc1394_control.c:2049: `handle' undeclared (first use in this function)
dc1394_control.c:2049: `node' undeclared (first use in this function)
dc1394_control.c:2049: `gain' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2053: parse error before "handle"
dc1394_control.c: In function `dc1394_set_gain':
dc1394_control.c:2056: `handle' undeclared (first use in this function)
dc1394_control.c:2056: `node' undeclared (first use in this function)
dc1394_control.c:2056: `gain' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2060: parse error before "handle"
dc1394_control.c: In function `dc1394_get_iris':
dc1394_control.c:2063: `handle' undeclared (first use in this function)
dc1394_control.c:2063: `node' undeclared (first use in this function)
dc1394_control.c:2063: `iris' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2067: parse error before "handle"
dc1394_control.c: In function `dc1394_set_iris':
dc1394_control.c:2070: `handle' undeclared (first use in this function)
dc1394_control.c:2070: `node' undeclared (first use in this function)
dc1394_control.c:2070: `iris' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2074: parse error before "handle"
dc1394_control.c: In function `dc1394_get_focus':
dc1394_control.c:2077: `handle' undeclared (first use in this function)
dc1394_control.c:2077: `node' undeclared (first use in this function)
dc1394_control.c:2077: `focus' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2081: parse error before "handle"
dc1394_control.c: In function `dc1394_set_focus':
dc1394_control.c:2084: `handle' undeclared (first use in this function)
dc1394_control.c:2084: `node' undeclared (first use in this function)
dc1394_control.c:2084: `focus' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2088: parse error before "handle"
dc1394_control.c: In function `dc1394_get_temperature':
dc1394_control.c:2092: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2092: parse error before "value"
dc1394_control.c:2093: `handle' undeclared (first use in this function)
dc1394_control.c:2093: `node' undeclared (first use in this function)
dc1394_control.c:2094: `value' undeclared (first use in this function)
dc1394_control.c:2095: `target_temperature' undeclared (first use in this function)
dc1394_control.c:2096: `temperature' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2101: parse error before "handle"
dc1394_control.c: In function `dc1394_set_temperature':
dc1394_control.c:2105: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2105: parse error before "curval"
dc1394_control.c:2107: `handle' undeclared (first use in this function)
dc1394_control.c:2107: `node' undeclared (first use in this function)
dc1394_control.c:2108: `curval' undeclared (first use in this function)
dc1394_control.c:2113: `target_temperature' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2120: parse error before "handle"
dc1394_control.c: In function `dc1394_get_trigger_mode':
dc1394_control.c:2123: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2123: parse error before "value"
dc1394_control.c:2124: `handle' undeclared (first use in this function)
dc1394_control.c:2124: `node' undeclared (first use in this function)
dc1394_control.c:2125: `value' undeclared (first use in this function)
dc1394_control.c:2127: `mode' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2132: parse error before "handle"
dc1394_control.c: In function `dc1394_set_trigger_mode':
dc1394_control.c:2136: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2136: parse error before "curval"
dc1394_control.c:2138: `mode' undeclared (first use in this function)
dc1394_control.c:2143: `handle' undeclared (first use in this function)
dc1394_control.c:2143: `node' undeclared (first use in this function)
dc1394_control.c:2144: `curval' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2157: parse error before "handle"
dc1394_control.c: In function `dc1394_get_zoom':
dc1394_control.c:2160: `handle' undeclared (first use in this function)
dc1394_control.c:2160: `node' undeclared (first use in this function)
dc1394_control.c:2160: `zoom' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2164: parse error before "handle"
dc1394_control.c: In function `dc1394_set_zoom':
dc1394_control.c:2167: `handle' undeclared (first use in this function)
dc1394_control.c:2167: `node' undeclared (first use in this function)
dc1394_control.c:2167: `zoom' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2171: parse error before "handle"
dc1394_control.c: In function `dc1394_get_pan':
dc1394_control.c:2174: `handle' undeclared (first use in this function)
dc1394_control.c:2174: `node' undeclared (first use in this function)
dc1394_control.c:2174: `pan' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2178: parse error before "handle"
dc1394_control.c: In function `dc1394_set_pan':
dc1394_control.c:2181: `handle' undeclared (first use in this function)
dc1394_control.c:2181: `node' undeclared (first use in this function)
dc1394_control.c:2181: `pan' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2185: parse error before "handle"
dc1394_control.c: In function `dc1394_get_tilt':
dc1394_control.c:2188: `handle' undeclared (first use in this function)
dc1394_control.c:2188: `node' undeclared (first use in this function)
dc1394_control.c:2188: `tilt' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2192: parse error before "handle"
dc1394_control.c: In function `dc1394_set_tilt':
dc1394_control.c:2195: `handle' undeclared (first use in this function)
dc1394_control.c:2195: `node' undeclared (first use in this function)
dc1394_control.c:2195: `tilt' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2199: parse error before "handle"
dc1394_control.c: In function `dc1394_get_optical_filter':
dc1394_control.c:2202: `handle' undeclared (first use in this function)
dc1394_control.c:2202: `node' undeclared (first use in this function)
dc1394_control.c:2203: `optical_filter' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2207: parse error before "handle"
dc1394_control.c: In function `dc1394_set_optical_filter':
dc1394_control.c:2210: `handle' undeclared (first use in this function)
dc1394_control.c:2210: `node' undeclared (first use in this function)
dc1394_control.c:2211: `optical_filter' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2215: parse error before "handle"
dc1394_control.c: In function `dc1394_get_capture_size':
dc1394_control.c:2218: `handle' undeclared (first use in this function)
dc1394_control.c:2218: `node' undeclared (first use in this function)
dc1394_control.c:2219: `capture_size' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2223: parse error before "handle"
dc1394_control.c: In function `dc1394_set_capture_size':
dc1394_control.c:2226: `handle' undeclared (first use in this function)
dc1394_control.c:2226: `node' undeclared (first use in this function)
dc1394_control.c:2227: `capture_size' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2231: parse error before "handle"
dc1394_control.c: In function `dc1394_get_capture_quality':
dc1394_control.c:2234: `handle' undeclared (first use in this function)
dc1394_control.c:2234: `node' undeclared (first use in this function)
dc1394_control.c:2235: `capture_quality' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2239: parse error before "handle"
dc1394_control.c: In function `dc1394_set_capture_quality':
dc1394_control.c:2242: `handle' undeclared (first use in this function)
dc1394_control.c:2242: `node' undeclared (first use in this function)
dc1394_control.c:2243: `capture_quality' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2247: parse error before "handle"
dc1394_control.c: In function `dc1394_get_feature_value':
dc1394_control.c:2250: `handle' undeclared (first use in this function)
dc1394_control.c:2250: `node' undeclared (first use in this function)
dc1394_control.c:2250: `feature' undeclared (first use in this function)
dc1394_control.c:2250: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2254: parse error before "handle"
dc1394_control.c: In function `dc1394_set_feature_value':
dc1394_control.c:2257: `handle' undeclared (first use in this function)
dc1394_control.c:2257: `node' undeclared (first use in this function)
dc1394_control.c:2257: `feature' undeclared (first use in this function)
dc1394_control.c:2257: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2261: parse error before "handle"
dc1394_control.c: In function `dc1394_is_feature_present':
dc1394_control.c:2264: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2264: parse error before "offset"
dc1394_control.c:2265: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2267: `feature' undeclared (first use in this function)
dc1394_control.c:2267: `offset' undeclared (first use in this function)
dc1394_control.c:2269: `handle' undeclared (first use in this function)
dc1394_control.c:2269: `node' undeclared (first use in this function)
dc1394_control.c:2269: `quadval' undeclared (first use in this function)
dc1394_control.c:2276: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2287: parse error before "handle"
dc1394_control.c: In function `dc1394_has_one_push_auto':
dc1394_control.c:2290: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2290: parse error before "offset"
dc1394_control.c:2291: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2293: `feature' undeclared (first use in this function)
dc1394_control.c:2293: `offset' undeclared (first use in this function)
dc1394_control.c:2295: `handle' undeclared (first use in this function)
dc1394_control.c:2295: `node' undeclared (first use in this function)
dc1394_control.c:2295: `quadval' undeclared (first use in this function)
dc1394_control.c:2302: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2313: parse error before "handle"
dc1394_control.c: In function `dc1394_is_one_push_in_operation':
dc1394_control.c:2316: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2316: parse error before "offset"
dc1394_control.c:2317: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2319: `feature' undeclared (first use in this function)
dc1394_control.c:2324: `offset' undeclared (first use in this function)
dc1394_control.c:2326: `handle' undeclared (first use in this function)
dc1394_control.c:2326: `node' undeclared (first use in this function)
dc1394_control.c:2326: `quadval' undeclared (first use in this function)
dc1394_control.c:2333: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2344: parse error before "handle"
dc1394_control.c: In function `dc1394_start_one_push_operation':
dc1394_control.c:2347: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2347: parse error before "offset"
dc1394_control.c:2348: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2350: `feature' undeclared (first use in this function)
dc1394_control.c:2355: `offset' undeclared (first use in this function)
dc1394_control.c:2357: `handle' undeclared (first use in this function)
dc1394_control.c:2357: `node' undeclared (first use in this function)
dc1394_control.c:2357: `curval' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2375: parse error before "handle"
dc1394_control.c: In function `dc1394_can_read_out':
dc1394_control.c:2378: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2378: parse error before "offset"
dc1394_control.c:2379: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2381: `feature' undeclared (first use in this function)
dc1394_control.c:2381: `offset' undeclared (first use in this function)
dc1394_control.c:2383: `handle' undeclared (first use in this function)
dc1394_control.c:2383: `node' undeclared (first use in this function)
dc1394_control.c:2383: `quadval' undeclared (first use in this function)
dc1394_control.c:2390: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2401: parse error before "handle"
dc1394_control.c: In function `dc1394_can_turn_on_off':
dc1394_control.c:2404: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2404: parse error before "offset"
dc1394_control.c:2405: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2407: `feature' undeclared (first use in this function)
dc1394_control.c:2407: `offset' undeclared (first use in this function)
dc1394_control.c:2409: `handle' undeclared (first use in this function)
dc1394_control.c:2409: `node' undeclared (first use in this function)
dc1394_control.c:2409: `quadval' undeclared (first use in this function)
dc1394_control.c:2416: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2427: parse error before "handle"
dc1394_control.c: In function `dc1394_is_feature_on':
dc1394_control.c:2430: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2430: parse error before "offset"
dc1394_control.c:2431: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2433: `feature' undeclared (first use in this function)
dc1394_control.c:2433: `offset' undeclared (first use in this function)
dc1394_control.c:2435: `handle' undeclared (first use in this function)
dc1394_control.c:2435: `node' undeclared (first use in this function)
dc1394_control.c:2435: `quadval' undeclared (first use in this function)
dc1394_control.c:2442: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2453: parse error before "handle"
dc1394_control.c: In function `dc1394_feature_on_off':
dc1394_control.c:2456: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2456: parse error before "offset"
dc1394_control.c:2457: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2459: `feature' undeclared (first use in this function)
dc1394_control.c:2459: `offset' undeclared (first use in this function)
dc1394_control.c:2461: `handle' undeclared (first use in this function)
dc1394_control.c:2461: `node' undeclared (first use in this function)
dc1394_control.c:2461: `curval' undeclared (first use in this function)
dc1394_control.c:2466: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2487: parse error before "handle"
dc1394_control.c: In function `dc1394_has_auto_mode':
dc1394_control.c:2490: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2490: parse error before "offset"
dc1394_control.c:2491: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2493: `feature' undeclared (first use in this function)
dc1394_control.c:2498: `offset' undeclared (first use in this function)
dc1394_control.c:2500: `handle' undeclared (first use in this function)
dc1394_control.c:2500: `node' undeclared (first use in this function)
dc1394_control.c:2500: `quadval' undeclared (first use in this function)
dc1394_control.c:2507: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2518: parse error before "handle"
dc1394_control.c: In function `dc1394_has_manual_mode':
dc1394_control.c:2521: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2521: parse error before "offset"
dc1394_control.c:2522: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2524: `feature' undeclared (first use in this function)
dc1394_control.c:2529: `offset' undeclared (first use in this function)
dc1394_control.c:2531: `handle' undeclared (first use in this function)
dc1394_control.c:2531: `node' undeclared (first use in this function)
dc1394_control.c:2531: `quadval' undeclared (first use in this function)
dc1394_control.c:2538: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2549: parse error before "handle"
dc1394_control.c: In function `dc1394_is_feature_auto':
dc1394_control.c:2552: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2552: parse error before "offset"
dc1394_control.c:2553: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2555: `feature' undeclared (first use in this function)
dc1394_control.c:2560: `offset' undeclared (first use in this function)
dc1394_control.c:2562: `handle' undeclared (first use in this function)
dc1394_control.c:2562: `node' undeclared (first use in this function)
dc1394_control.c:2562: `quadval' undeclared (first use in this function)
dc1394_control.c:2569: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2580: parse error before "handle"
dc1394_control.c: In function `dc1394_auto_on_off':
dc1394_control.c:2583: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2583: parse error before "offset"
dc1394_control.c:2584: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2586: `feature' undeclared (first use in this function)
dc1394_control.c:2591: `offset' undeclared (first use in this function)
dc1394_control.c:2593: `handle' undeclared (first use in this function)
dc1394_control.c:2593: `node' undeclared (first use in this function)
dc1394_control.c:2593: `curval' undeclared (first use in this function)
dc1394_control.c:2598: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2619: parse error before "handle"
dc1394_control.c: In function `dc1394_get_min_value':
dc1394_control.c:2622: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2622: parse error before "offset"
dc1394_control.c:2623: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2625: `feature' undeclared (first use in this function)
dc1394_control.c:2630: `offset' undeclared (first use in this function)
dc1394_control.c:2632: `handle' undeclared (first use in this function)
dc1394_control.c:2632: `node' undeclared (first use in this function)
dc1394_control.c:2632: `quadval' undeclared (first use in this function)
dc1394_control.c:2637: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2642: parse error before "handle"
dc1394_control.c: In function `dc1394_get_max_value':
dc1394_control.c:2645: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2645: parse error before "offset"
dc1394_control.c:2646: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2648: `feature' undeclared (first use in this function)
dc1394_control.c:2653: `offset' undeclared (first use in this function)
dc1394_control.c:2655: `handle' undeclared (first use in this function)
dc1394_control.c:2655: `node' undeclared (first use in this function)
dc1394_control.c:2655: `quadval' undeclared (first use in this function)
dc1394_control.c:2660: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2669: parse error before "handle"
dc1394_control.c: In function `dc1394_get_memory_save_ch':
dc1394_control.c:2672: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2672: parse error before "value"
dc1394_control.c:2673: `handle' undeclared (first use in this function)
dc1394_control.c:2673: `node' undeclared (first use in this function)
dc1394_control.c:2674: `value' undeclared (first use in this function)
dc1394_control.c:2675: invalid type argument of `unary *'
dc1394_control.c: At top level:
dc1394_control.c:2681: parse error before "handle"
dc1394_control.c: In function `dc1394_get_memory_load_ch':
dc1394_control.c:2684: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2684: parse error before "value"
dc1394_control.c:2685: `handle' undeclared (first use in this function)
dc1394_control.c:2685: `node' undeclared (first use in this function)
dc1394_control.c:2686: `value' undeclared (first use in this function)
dc1394_control.c:2687: invalid type argument of `unary *'
dc1394_control.c: At top level:
dc1394_control.c:2693: parse error before "handle"
dc1394_control.c: In function `dc1394_is_memory_save_in_operation':
dc1394_control.c:2696: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2696: parse error before "quadlet"
dc1394_control.c:2697: `handle' undeclared (first use in this function)
dc1394_control.c:2697: `node' undeclared (first use in this function)
dc1394_control.c:2698: `quadlet' undeclared (first use in this function)
dc1394_control.c:2699: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2704: parse error before "handle"
dc1394_control.c: In function `dc1394_set_memory_save_ch':
dc1394_control.c:2707: `handle' undeclared (first use in this function)
dc1394_control.c:2707: `node' undeclared (first use in this function)
dc1394_control.c:2708: `quadlet_t' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2713: parse error before "handle"
dc1394_control.c: In function `dc1394_memory_save':
dc1394_control.c:2715: `handle' undeclared (first use in this function)
dc1394_control.c:2715: `node' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2721: parse error before "handle"
dc1394_control.c: In function `dc1394_memory_load':
dc1394_control.c:2723: `handle' undeclared (first use in this function)
dc1394_control.c:2723: `node' undeclared (first use in this function)
dc1394_control.c:2724: `quadlet_t' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2733: parse error before "handle"
dc1394_control.c: In function `dc1394_set_trigger_polarity':
dc1394_control.c:2737: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2737: parse error before "curval"
dc1394_control.c:2739: `handle' undeclared (first use in this function)
dc1394_control.c:2739: `node' undeclared (first use in this function)
dc1394_control.c:2740: `curval' undeclared (first use in this function)
dc1394_control.c:2745: `polarity' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2752: parse error before "handle"
dc1394_control.c: In function `dc1394_get_trigger_polarity':
dc1394_control.c:2755: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2755: parse error before "value"
dc1394_control.c:2756: `handle' undeclared (first use in this function)
dc1394_control.c:2756: `node' undeclared (first use in this function)
dc1394_control.c:2757: `value' undeclared (first use in this function)
dc1394_control.c:2759: `polarity' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2764: parse error before "handle"
dc1394_control.c: In function `dc1394_trigger_has_polarity':
dc1394_control.c:2767: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2767: parse error before "offset"
dc1394_control.c:2768: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2770: `offset' undeclared (first use in this function)
dc1394_control.c:2772: `handle' undeclared (first use in this function)
dc1394_control.c:2772: `node' undeclared (first use in this function)
dc1394_control.c:2775: `quadval' undeclared (first use in this function)
dc1394_control.c:2782: `polarity' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2793: parse error before "handle"
dc1394_control.c: In function `dc1394_set_trigger_on_off':
dc1394_control.c:2796: `handle' undeclared (first use in this function)
dc1394_control.c:2796: `node' undeclared (first use in this function)
dc1394_control.c:2796: `on_off' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2800: parse error before "handle"
dc1394_control.c: In function `dc1394_get_trigger_on_off':
dc1394_control.c:2803: `handle' undeclared (first use in this function)
dc1394_control.c:2803: `node' undeclared (first use in this function)
dc1394_control.c:2803: `on_off' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2807: parse error before "handle"
dc1394_control.c: In function `dc1394_query_absolute_control':
dc1394_control.c:2810: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2810: parse error before "offset"
dc1394_control.c:2811: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2813: `feature' undeclared (first use in this function)
dc1394_control.c:2813: `offset' undeclared (first use in this function)
dc1394_control.c:2815: `handle' undeclared (first use in this function)
dc1394_control.c:2815: `node' undeclared (first use in this function)
dc1394_control.c:2815: `quadval' undeclared (first use in this function)
dc1394_control.c:2822: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2833: parse error before "handle"
dc1394_control.c: In function `dc1394_absolute_setting_on_off':
dc1394_control.c:2836: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2836: parse error before "offset"
dc1394_control.c:2837: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2840: `feature' undeclared (first use in this function)
dc1394_control.c:2840: `offset' undeclared (first use in this function)
dc1394_control.c:2842: `handle' undeclared (first use in this function)
dc1394_control.c:2842: `node' undeclared (first use in this function)
dc1394_control.c:2842: `curval' undeclared (first use in this function)
dc1394_control.c:2847: `value' undeclared (first use in this function)
dc1394_control.c: At top level:
dc1394_control.c:2865: parse error before "handle"
dc1394_control.c: In function `dc1394_has_absolute_control':
dc1394_control.c:2868: `octlet_t' undeclared (first use in this function)
dc1394_control.c:2868: parse error before "offset"
dc1394_control.c:2869: `quadlet_t' undeclared (first use in this function)
dc1394_control.c:2871: `feature' undeclared (first use in this function)
dc1394_control.c:2871: `offset' undeclared (first use in this function)
dc1394_control.c:2873: `handle' undeclared (first use in this function)
dc1394_control.c:2873: `node' undeclared (first use in this function)
dc1394_control.c:2873: `quadval' undeclared (first use in this function)
dc1394_control.c:2880: `value' undeclared (first use in this function)
make[2]: *** [dc1394_control.lo] Error 1
make[2]: Leaving directory `/home/jose/Documents/libdc1394-0.9.1/libdc1394'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/home/jose/Documents/libdc1394-0.9.1'
make: *** [all-recursive-am] Error 2

--Boundary_(ID_p5RYA6orayojuB0czuxjDA)--



