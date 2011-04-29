From: Gene Heskett <gene.heskett@gmail.com>
Subject: Re: firewire question, kernel-2.6.38.4
Date: Fri, 29 Apr 2011 12:09:04 -0400
References: <201104281025.37767.gene.heskett@gmail.com>
	<201104290935.46457.gene.heskett@gmail.com>
	<4DBACE00.6030000@ladisch.de>
In-Reply-To: <4DBACE00.6030000@ladisch.de>
MIME-Version: 1.0
Message-Id: <201104291209.04106.gene.heskett@gmail.com>
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Friday, April 29, 2011 11:45:23 AM Clemens Ladisch did opine:

> Gene Heskett wrote:
> > How about the earlier one, I had to remove the 2.0.5 devel pkg before
> > dvgrab would build.  I can't remove the earlier version as it will
> > take quite a few libs and major pieces of kde with it,
> 
> This makes it likely that your actual library is still the old one
> which doesn't know about the new /dev/fw* files.
> 
> Please compare this one's time stamp:
> > /usr/lib/libraw1394.la
> 
> with that of the .so files, and remove it if it's old.
> 
> Make sure that this symbolic link:
> > /usr/lib/libraw1394.so
> 
> points to the new so.11.
> 
> > /usr/lib/libraw1394.so.11
> > /usr/lib/libraw1394.so.11.0.1
> > /usr/lib/libraw1394.so.8
> > /usr/lib/libraw1394.so.8.2.0
> 
> You might want to remove the so.8 files, just to be sure.
> 
> Then try dvgrab again (recompiling shouldn't be necessary).
I now have:
[root@coyote lib]# ls -l libraw*
lrwxrwxrwx 1 root root    16 Apr 29 11:41 libraw1394.so -> libraw1394.so.11*
lrwxrwxrwx 1 root root    20 Apr 29 07:34 libraw1394.so.11 -> libraw1394.so.11.0.1*
-rwxr-xr-x 1 root root 57032 Jul 13  2010 libraw1394.so.11.0.1*

Similar problem:
root@coyote lib]# /usr/local/bin/dvgrab -i
/usr/local/bin/dvgrab: error while loading shared libraries: libraw1394.so.8: cannot open shared object file: No such file or directory

It wants the older version.

And I cannot even remake dvgrab, libavc1394 is linked against the old 
libraw1394.so.8 I removed, and this is going to lead to dependency hell.

A later libavc1394 is not available from the pclos repo's.

[root@coyote dvgrab-3.5]# ./configure;make
[snip clean ./configure output]
make  all-am
make[1]: Entering directory `/usr/src/dvgrab-3.5'
g++ -D_REENTRANT -D_FILE_OFFSET_BITS=64 -g -O2   -o dvgrab avi.o dvframe.o dvgrab.o error.o filehandler.o frame.o hdvframe.o iec13818-1.o 
iec13818-2.o ieee1394io.o io.o main.o raw1394util.o riff.o smiltime.o stringutils.o v4l2reader.o srt.o -lraw1394 -lavc1394 -lrom1394 -
lraw1394 -liec61883 -lraw1394 -ldv -lm -lquicktime -lpthread -lm -lz -ldl   -ljpeg -lpthread
/usr/bin/ld: warning: libraw1394.so.8, needed by /usr/lib/gcc/i586-mandriva-linux-gnu/4.5.2/../../../libavc1394.so, not found (try using -
rpath or -rpath-link)
make[1]: Leaving directory `/usr/src/dvgrab-3.5'

[root@coyote dvgrab-3.5]# cd /usr/lib

[root@coyote lib]# ls -l libavc1394*
-rw-r--r-- 1 root root 17084 Mar 23  2010 libavc1394.a
-rwxr-xr-x 1 root root   830 Mar 23  2010 libavc1394.la*
lrwxrwxrwx 1 root root    19 Apr 29 08:21 libavc1394.so -> libavc1394.so.0.3.0*
lrwxrwxrwx 1 root root    19 Apr  6  2010 libavc1394.so.0 -> libavc1394.so.0.3.0*
-rwxr-xr-x 1 root root 16644 Mar 23  2010 libavc1394.so.0.3.0*

The thing I can't quite grok is that if I use synaptic to see if I can 
remove the older versions, it takes about 50 pkgs out of the heart of 
kde-4.6.2 with it, about 20 pkgs from vlc and the rest of the firewire 
related libraries.

So I believe its time I tossed this back into texstar's center ring, he is 
the never sleeps coder who does most of the pclos distro's packaging.
 
> Regards,
> Clemens

To you too, Clemens, and many thanks.

-- 
Cheers, Gene
"There are four boxes to be used in defense of liberty:
 soap, ballot, jury, and ammo. Please use in that order."
-Ed Howdershelt (Author)
<http://tinyurl.com/ddg5bz>
<http://www.cantrip.org/gatto.html>
No violence, gentlemen -- no violence, I beg of you!  Consider the furniture!
		-- Sherlock Holmes



