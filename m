Subject: announcing ddr1394
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1038172311.682.12.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 24 13:21:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

ddr1394 is a new project I have started that is an IEEE 1394 digital
disk recorder for IEC 61883 streams. This means it emulates a DV VTR or
D-VHS deck minus any enocoders or decoders. It uses all bleeding edge
code from libraw1394/rawiso to librom1394, libavc1394, and libplug1394.
In other words, subversion and cvs versions of everything. The DV mode
still uses dv1394. Soon, the project will appear in linux1394.org
Subversion, and portions will be moved into another new project,
libiec61883, also to appear in linux1394.org Subversion. In the
meantime, if you are curious and want to investigate it, you can pickup
a copy of the source at 

http://www.dennedy.org/pub/ddr1394-0.1.0.tar.gz

You'll also find in this directory a small mpeg2 transport stream,
ncaa.tp.bz2, if you need a known good HD mpeg2-ts file to work with.

P.S. You may not like the fact that it is written in C++, but it is very
basic C++ -- nothing too fancy. If you indicate that you are willing to
help in a major way and prefer only C, then I will gladly help convert
to C and maybe GLib for some use of data structures.





