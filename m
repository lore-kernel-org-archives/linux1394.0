From: Francois Retief <fgretief@sun.ac.za>
Subject: Re: Announce: Nosy, pcilynx based IEEE1394 sniffer
References: <3F30083B.2030203@bitplanet.net> <20030806030216.GT500@phunnypharm.org> <200308061756.37432.bhards@bigpond.net.au>
In-Reply-To: <200308061756.37432.bhards@bigpond.net.au>
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_BaPM/MMHqJJ8BgL"
Message-Id: <200308061437.21903.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug  6 05:38:09 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--Boundary-00=_BaPM/MMHqJJ8BgL
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello all,

On Wednesday 06 August 2003 09:56, Brad Hards wrote:
> On Wed, 6 Aug 2003 13:02 pm, Ben Collins wrote:
> > > Nice.
> > > Instead of writing your own GUI, it might be easier to adapt something
> > > like Ethereal (http://www.ethereal.com), which has a lot of the hard
> > > stuff done. There are a couple of options for how the interface between
> > > the kernel and the application proper could be done - interface it into
> > > libpcap, or use a custom Ethereal library (wiretip). Probably the
> > > latter
>
> s/wiretip/wiretap
>
> > > makes more sense. If this is of interest, drop on over to
> > > ethereal-dev@ethereal.com
> >
> > I'd paid money to see ieee1394 packets in ethereal :)
>
> Nit: "will pay" or "have paid"?
>
> OK, lets see what we can do. Is there an example of using libraw1394 to
> just print a hex dump of every packet that the host stack sees?
>
> Brad
>

Attached is a patch for ethereal 0.9.6 that add a plug-in for IEEE 1394 
packets.  The plug-in was a first attempt and was only used to display iso 
packets.  I used the isodump program from libraw1394 to capture an iso stream 
and converted the file to a wiretap file format.  Ethereal was then used to 
view the raw iso packets.  Unfortunately, I never completed the exercise do 
to other commitments.

Hope it helps somebody.

Cheers 
  Francois

-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University

--Boundary-00=_BaPM/MMHqJJ8BgL
Content-Type: text/x-diff;
  charset="iso-8859-1";
  name="ethereal-0.9.6.firewire.plugin.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="ethereal-0.9.6.firewire.plugin.patch"

diff -u3 -P -r ethereal-0.9.6.orig/configure.in ethereal-0.9.6.1394/configure.in
--- ethereal-0.9.6.orig/configure.in	2002-08-17 19:53:19.000000000 +0200
+++ ethereal-0.9.6.1394/configure.in	2002-09-26 18:49:01.000000000 +0200
@@ -697,6 +697,7 @@
   plugins/giop/Makefile
   plugins/gryphon/Makefile
   plugins/mgcp/Makefile
+  plugins/firewire/Makefile
   tools/Makefile
   tools/lemon/Makefile
   ,)
diff -u3 -P -r ethereal-0.9.6.orig/Makefile.am ethereal-0.9.6.1394/Makefile.am
--- ethereal-0.9.6.orig/Makefile.am	2002-08-21 01:18:26.000000000 +0200
+++ ethereal-0.9.6.1394/Makefile.am	2002-09-26 18:48:28.000000000 +0200
@@ -367,7 +367,8 @@
 	plugins/giop/packet-cosnaming.c \
 	plugins/giop/packet-coseventcomm.c \
 	plugins/gryphon/packet-gryphon.c \
-	plugins/mgcp/packet-mgcp.c
+	plugins/mgcp/packet-mgcp.c \
+	plugins/firewire/packet-ieee1394.c
 
 
 plugin_static_ldadd = \
@@ -397,14 +398,16 @@
 	plugins/giop/packet-cosnaming-static.o \
 	plugins/giop/packet-coseventcomm-static.o \
 	plugins/gryphon/packet-gryphon-static.o \
-	plugins/mgcp/packet-mgcp-static.o
+	plugins/mgcp/packet-mgcp-static.o \
+	plugins/firewire/packet-ieee1394-static.o
 
 plugin_libs = \
 	plugins/docsis/docsis.la \
 	plugins/giop/cosnaming.la \
 	plugins/giop/coseventcomm.la \
 	plugins/gryphon/gryphon.la \
-	plugins/mgcp/mgcp.la
+	plugins/mgcp/mgcp.la \
+	plugins/firewire/firewire.la
 
 plugin_ldadd = \
 	"-dlopen" self	\
@@ -412,7 +415,8 @@
 	"-dlopen" plugins/giop/cosnaming.la \
 	"-dlopen" plugins/giop/coseventcomm.la \
 	"-dlopen" plugins/gryphon/gryphon.la \
-	"-dlopen" plugins/mgcp/mgcp.la
+	"-dlopen" plugins/mgcp/mgcp.la \
+	"-dlopen" plugins/firewire/firewire.la
 else
 plugin_src =
 
diff -u3 -P -r ethereal-0.9.6.orig/plugins/firewire/AUTHORS ethereal-0.9.6.1394/plugins/firewire/AUTHORS
--- ethereal-0.9.6.orig/plugins/firewire/AUTHORS	1970-01-01 02:00:00.000000000 +0200
+++ ethereal-0.9.6.1394/plugins/firewire/AUTHORS	2002-09-26 17:52:00.000000000 +0200
@@ -0,0 +1,2 @@
+Author :
+Francois Retief <fgretief@sun.ac.za>
diff -u3 -P -r ethereal-0.9.6.orig/plugins/firewire/COPYING ethereal-0.9.6.1394/plugins/firewire/COPYING
--- ethereal-0.9.6.orig/plugins/firewire/COPYING	1970-01-01 02:00:00.000000000 +0200
+++ ethereal-0.9.6.1394/plugins/firewire/COPYING	1999-12-15 08:53:23.000000000 +0200
@@ -0,0 +1,340 @@
+		    GNU GENERAL PUBLIC LICENSE
+		       Version 2, June 1991
+
+ Copyright (C) 1989, 1991 Free Software Foundation, Inc.
+     59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
+ Everyone is permitted to copy and distribute verbatim copies
+ of this license document, but changing it is not allowed.
+
+			    Preamble
+
+  The licenses for most software are designed to take away your
+freedom to share and change it.  By contrast, the GNU General Public
+License is intended to guarantee your freedom to share and change free
+software--to make sure the software is free for all its users.  This
+General Public License applies to most of the Free Software
+Foundation's software and to any other program whose authors commit to
+using it.  (Some other Free Software Foundation software is covered by
+the GNU Library General Public License instead.)  You can apply it to
+your programs, too.
+
+  When we speak of free software, we are referring to freedom, not
+price.  Our General Public Licenses are designed to make sure that you
+have the freedom to distribute copies of free software (and charge for
+this service if you wish), that you receive source code or can get it
+if you want it, that you can change the software or use pieces of it
+in new free programs; and that you know you can do these things.
+
+  To protect your rights, we need to make restrictions that forbid
+anyone to deny you these rights or to ask you to surrender the rights.
+These restrictions translate to certain responsibilities for you if you
+distribute copies of the software, or if you modify it.
+
+  For example, if you distribute copies of such a program, whether
+gratis or for a fee, you must give the recipients all the rights that
+you have.  You must make sure that they, too, receive or can get the
+source code.  And you must show them these terms so they know their
+rights.
+
+  We protect your rights with two steps: (1) copyright the software, and
+(2) offer you this license which gives you legal permission to copy,
+distribute and/or modify the software.
+
+  Also, for each author's protection and ours, we want to make certain
+that everyone understands that there is no warranty for this free
+software.  If the software is modified by someone else and passed on, we
+want its recipients to know that what they have is not the original, so
+that any problems introduced by others will not reflect on the original
+authors' reputations.
+
+  Finally, any free program is threatened constantly by software
+patents.  We wish to avoid the danger that redistributors of a free
+program will individually obtain patent licenses, in effect making the
+program proprietary.  To prevent this, we have made it clear that any
+patent must be licensed for everyone's free use or not licensed at all.
+
+  The precise terms and conditions for copying, distribution and
+modification follow.
+
+		    GNU GENERAL PUBLIC LICENSE
+   TERMS AND CONDITIONS FOR COPYING, DISTRIBUTION AND MODIFICATION
+
+  0. This License applies to any program or other work which contains
+a notice placed by the copyright holder saying it may be distributed
+under the terms of this General Public License.  The "Program", below,
+refers to any such program or work, and a "work based on the Program"
+means either the Program or any derivative work under copyright law:
+that is to say, a work containing the Program or a portion of it,
+either verbatim or with modifications and/or translated into another
+language.  (Hereinafter, translation is included without limitation in
+the term "modification".)  Each licensee is addressed as "you".
+
+Activities other than copying, distribution and modification are not
+covered by this License; they are outside its scope.  The act of
+running the Program is not restricted, and the output from the Program
+is covered only if its contents constitute a work based on the
+Program (independent of having been made by running the Program).
+Whether that is true depends on what the Program does.
+
+  1. You may copy and distribute verbatim copies of the Program's
+source code as you receive it, in any medium, provided that you
+conspicuously and appropriately publish on each copy an appropriate
+copyright notice and disclaimer of warranty; keep intact all the
+notices that refer to this License and to the absence of any warranty;
+and give any other recipients of the Program a copy of this License
+along with the Program.
+
+You may charge a fee for the physical act of transferring a copy, and
+you may at your option offer warranty protection in exchange for a fee.
+
+  2. You may modify your copy or copies of the Program or any portion
+of it, thus forming a work based on the Program, and copy and
+distribute such modifications or work under the terms of Section 1
+above, provided that you also meet all of these conditions:
+
+    a) You must cause the modified files to carry prominent notices
+    stating that you changed the files and the date of any change.
+
+    b) You must cause any work that you distribute or publish, that in
+    whole or in part contains or is derived from the Program or any
+    part thereof, to be licensed as a whole at no charge to all third
+    parties under the terms of this License.
+
+    c) If the modified program normally reads commands interactively
+    when run, you must cause it, when started running for such
+    interactive use in the most ordinary way, to print or display an
+    announcement including an appropriate copyright notice and a
+    notice that there is no warranty (or else, saying that you provide
+    a warranty) and that users may redistribute the program under
+    these conditions, and telling the user how to view a copy of this
+    License.  (Exception: if the Program itself is interactive but
+    does not normally print such an announcement, your work based on
+    the Program is not required to print an announcement.)
+
+These requirements apply to the modified work as a whole.  If
+identifiable sections of that work are not derived from the Program,
+and can be reasonably considered independent and separate works in
+themselves, then this License, and its terms, do not apply to those
+sections when you distribute them as separate works.  But when you
+distribute the same sections as part of a whole which is a work based
+on the Program, the distribution of the whole must be on the terms of
+this License, whose permissions for other licensees extend to the
+entire whole, and thus to each and every part regardless of who wrote it.
+
+Thus, it is not the intent of this section to claim rights or contest
+your rights to work written entirely by you; rather, the intent is to
+exercise the right to control the distribution of derivative or
+collective works based on the Program.
+
+In addition, mere aggregation of another work not based on the Program
+with the Program (or with a work based on the Program) on a volume of
+a storage or distribution medium does not bring the other work under
+the scope of this License.
+
+  3. You may copy and distribute the Program (or a work based on it,
+under Section 2) in object code or executable form under the terms of
+Sections 1 and 2 above provided that you also do one of the following:
+
+    a) Accompany it with the complete corresponding machine-readable
+    source code, which must be distributed under the terms of Sections
+    1 and 2 above on a medium customarily used for software interchange; or,
+
+    b) Accompany it with a written offer, valid for at least three
+    years, to give any third party, for a charge no more than your
+    cost of physically performing source distribution, a complete
+    machine-readable copy of the corresponding source code, to be
+    distributed under the terms of Sections 1 and 2 above on a medium
+    customarily used for software interchange; or,
+
+    c) Accompany it with the information you received as to the offer
+    to distribute corresponding source code.  (This alternative is
+    allowed only for noncommercial distribution and only if you
+    received the program in object code or executable form with such
+    an offer, in accord with Subsection b above.)
+
+The source code for a work means the preferred form of the work for
+making modifications to it.  For an executable work, complete source
+code means all the source code for all modules it contains, plus any
+associated interface definition files, plus the scripts used to
+control compilation and installation of the executable.  However, as a
+special exception, the source code distributed need not include
+anything that is normally distributed (in either source or binary
+form) with the major components (compiler, kernel, and so on) of the
+operating system on which the executable runs, unless that component
+itself accompanies the executable.
+
+If distribution of executable or object code is made by offering
+access to copy from a designated place, then offering equivalent
+access to copy the source code from the same place counts as
+distribution of the source code, even though third parties are not
+compelled to copy the source along with the object code.
+
+  4. You may not copy, modify, sublicense, or distribute the Program
+except as expressly provided under this License.  Any attempt
+otherwise to copy, modify, sublicense or distribute the Program is
+void, and will automatically terminate your rights under this License.
+However, parties who have received copies, or rights, from you under
+this License will not have their licenses terminated so long as such
+parties remain in full compliance.
+
+  5. You are not required to accept this License, since you have not
+signed it.  However, nothing else grants you permission to modify or
+distribute the Program or its derivative works.  These actions are
+prohibited by law if you do not accept this License.  Therefore, by
+modifying or distributing the Program (or any work based on the
+Program), you indicate your acceptance of this License to do so, and
+all its terms and conditions for copying, distributing or modifying
+the Program or works based on it.
+
+  6. Each time you redistribute the Program (or any work based on the
+Program), the recipient automatically receives a license from the
+original licensor to copy, distribute or modify the Program subject to
+these terms and conditions.  You may not impose any further
+restrictions on the recipients' exercise of the rights granted herein.
+You are not responsible for enforcing compliance by third parties to
+this License.
+
+  7. If, as a consequence of a court judgment or allegation of patent
+infringement or for any other reason (not limited to patent issues),
+conditions are imposed on you (whether by court order, agreement or
+otherwise) that contradict the conditions of this License, they do not
+excuse you from the conditions of this License.  If you cannot
+distribute so as to satisfy simultaneously your obligations under this
+License and any other pertinent obligations, then as a consequence you
+may not distribute the Program at all.  For example, if a patent
+license would not permit royalty-free redistribution of the Program by
+all those who receive copies directly or indirectly through you, then
+the only way you could satisfy both it and this License would be to
+refrain entirely from distribution of the Program.
+
+If any portion of this section is held invalid or unenforceable under
+any particular circumstance, the balance of the section is intended to
+apply and the section as a whole is intended to apply in other
+circumstances.
+
+It is not the purpose of this section to induce you to infringe any
+patents or other property right claims or to contest validity of any
+such claims; this section has the sole purpose of protecting the
+integrity of the free software distribution system, which is
+implemented by public license practices.  Many people have made
+generous contributions to the wide range of software distributed
+through that system in reliance on consistent application of that
+system; it is up to the author/donor to decide if he or she is willing
+to distribute software through any other system and a licensee cannot
+impose that choice.
+
+This section is intended to make thoroughly clear what is believed to
+be a consequence of the rest of this License.
+
+  8. If the distribution and/or use of the Program is restricted in
+certain countries either by patents or by copyrighted interfaces, the
+original copyright holder who places the Program under this License
+may add an explicit geographical distribution limitation excluding
+those countries, so that distribution is permitted only in or among
+countries not thus excluded.  In such case, this License incorporates
+the limitation as if written in the body of this License.
+
+  9. The Free Software Foundation may publish revised and/or new versions
+of the General Public License from time to time.  Such new versions will
+be similar in spirit to the present version, but may differ in detail to
+address new problems or concerns.
+
+Each version is given a distinguishing version number.  If the Program
+specifies a version number of this License which applies to it and "any
+later version", you have the option of following the terms and conditions
+either of that version or of any later version published by the Free
+Software Foundation.  If the Program does not specify a version number of
+this License, you may choose any version ever published by the Free Software
+Foundation.
+
+  10. If you wish to incorporate parts of the Program into other free
+programs whose distribution conditions are different, write to the author
+to ask for permission.  For software which is copyrighted by the Free
+Software Foundation, write to the Free Software Foundation; we sometimes
+make exceptions for this.  Our decision will be guided by the two goals
+of preserving the free status of all derivatives of our free software and
+of promoting the sharing and reuse of software generally.
+
+			    NO WARRANTY
+
+  11. BECAUSE THE PROGRAM IS LICENSED FREE OF CHARGE, THERE IS NO WARRANTY
+FOR THE PROGRAM, TO THE EXTENT PERMITTED BY APPLICABLE LAW.  EXCEPT WHEN
+OTHERWISE STATED IN WRITING THE COPYRIGHT HOLDERS AND/OR OTHER PARTIES
+PROVIDE THE PROGRAM "AS IS" WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESSED
+OR IMPLIED, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
+MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE.  THE ENTIRE RISK AS
+TO THE QUALITY AND PERFORMANCE OF THE PROGRAM IS WITH YOU.  SHOULD THE
+PROGRAM PROVE DEFECTIVE, YOU ASSUME THE COST OF ALL NECESSARY SERVICING,
+REPAIR OR CORRECTION.
+
+  12. IN NO EVENT UNLESS REQUIRED BY APPLICABLE LAW OR AGREED TO IN WRITING
+WILL ANY COPYRIGHT HOLDER, OR ANY OTHER PARTY WHO MAY MODIFY AND/OR
+REDISTRIBUTE THE PROGRAM AS PERMITTED ABOVE, BE LIABLE TO YOU FOR DAMAGES,
+INCLUDING ANY GENERAL, SPECIAL, INCIDENTAL OR CONSEQUENTIAL DAMAGES ARISING
+OUT OF THE USE OR INABILITY TO USE THE PROGRAM (INCLUDING BUT NOT LIMITED
+TO LOSS OF DATA OR DATA BEING RENDERED INACCURATE OR LOSSES SUSTAINED BY
+YOU OR THIRD PARTIES OR A FAILURE OF THE PROGRAM TO OPERATE WITH ANY OTHER
+PROGRAMS), EVEN IF SUCH HOLDER OR OTHER PARTY HAS BEEN ADVISED OF THE
+POSSIBILITY OF SUCH DAMAGES.
+
+		     END OF TERMS AND CONDITIONS
+
+	    How to Apply These Terms to Your New Programs
+
+  If you develop a new program, and you want it to be of the greatest
+possible use to the public, the best way to achieve this is to make it
+free software which everyone can redistribute and change under these terms.
+
+  To do so, attach the following notices to the program.  It is safest
+to attach them to the start of each source file to most effectively
+convey the exclusion of warranty; and each file should have at least
+the "copyright" line and a pointer to where the full notice is found.
+
+    <one line to give the program's name and a brief idea of what it does.>
+    Copyright (C) <year>  <name of author>
+
+    This program is free software; you can redistribute it and/or modify
+    it under the terms of the GNU General Public License as published by
+    the Free Software Foundation; either version 2 of the License, or
+    (at your option) any later version.
+
+    This program is distributed in the hope that it will be useful,
+    but WITHOUT ANY WARRANTY; without even the implied warranty of
+    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+    GNU General Public License for more details.
+
+    You should have received a copy of the GNU General Public License
+    along with this program; if not, write to the Free Software
+    Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
+
+
+Also add information on how to contact you by electronic and paper mail.
+
+If the program is interactive, make it output a short notice like this
+when it starts in an interactive mode:
+
+    Gnomovision version 69, Copyright (C) year  name of author
+    Gnomovision comes with ABSOLUTELY NO WARRANTY; for details type `show w'.
+    This is free software, and you are welcome to redistribute it
+    under certain conditions; type `show c' for details.
+
+The hypothetical commands `show w' and `show c' should show the appropriate
+parts of the General Public License.  Of course, the commands you use may
+be called something other than `show w' and `show c'; they could even be
+mouse-clicks or menu items--whatever suits your program.
+
+You should also get your employer (if you work as a programmer) or your
+school, if any, to sign a "copyright disclaimer" for the program, if
+necessary.  Here is a sample; alter the names:
+
+  Yoyodyne, Inc., hereby disclaims all copyright interest in the program
+  `Gnomovision' (which makes passes at compilers) written by James Hacker.
+
+  <signature of Ty Coon>, 1 April 1989
+  Ty Coon, President of Vice
+
+This General Public License does not permit incorporating your program into
+proprietary programs.  If your program is a subroutine library, you may
+consider it more useful to permit linking proprietary applications with the
+library.  If this is what you want to do, use the GNU Library General
+Public License instead of this License.
diff -u3 -P -r ethereal-0.9.6.orig/plugins/firewire/Makefile.am ethereal-0.9.6.1394/plugins/firewire/Makefile.am
--- ethereal-0.9.6.orig/plugins/firewire/Makefile.am	1970-01-01 02:00:00.000000000 +0200
+++ ethereal-0.9.6.1394/plugins/firewire/Makefile.am	2002-09-26 19:15:57.000000000 +0200
@@ -0,0 +1,49 @@
+# Makefile.am
+# Automake file for Ethereal/Firewire plugin
+#
+# $Id$
+#
+# Ethereal - Network traffic analyzer
+# By Steve Limkemann <stevelim@dgtech.com>
+# Copyright 1998 Steve Limkemann
+#
+# 
+# This program is free software; you can redistribute it and/or
+# modify it under the terms of the GNU General Public License
+# as published by the Free Software Foundation; either version 2
+# of the License, or (at your option) any later version.
+# 
+# This program is distributed in the hope that it will be useful,
+# but WITHOUT ANY WARRANTY; without even the implied warranty of
+# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+# GNU General Public License for more details.
+# 
+# You should have received a copy of the GNU General Public License
+# along with this program; if not, write to the Free Software
+# Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA.
+#
+
+INCLUDES = -I$(top_srcdir)
+
+plugindir = @plugindir@
+
+plugin_LTLIBRARIES = firewire.la
+firewire_la_SOURCES = packet-ieee1394.c packet-ieee1394.h moduleinfo.h
+firewire_la_LDFLAGS = -module -avoid-version
+
+# Libs must be cleared, or else libtool won't create a shared module.
+# If your module needs to be linked against any particular libraries,
+# add them here.
+LIBS =
+
+firewire_la_DEPENDENCIES = packet-ieee1394-static.o
+
+packet-ieee1394-static.o:	packet-ieee1394.c moduleinfo.h
+	$(LTCOMPILE) -c -o packet-ieee1394-static.o -D__ETHEREAL_STATIC__ $(srcdir)/packet-ieee1394.c
+
+CLEANFILES = \
+	ieee1394 \
+	*~
+
+EXTRA_DIST = \
+	Makefile.nmake
diff -u3 -P -r ethereal-0.9.6.orig/plugins/firewire/Makefile.nmake ethereal-0.9.6.1394/plugins/firewire/Makefile.nmake
--- ethereal-0.9.6.orig/plugins/firewire/Makefile.nmake	1970-01-01 02:00:00.000000000 +0200
+++ ethereal-0.9.6.1394/plugins/firewire/Makefile.nmake	2002-09-26 18:51:26.000000000 +0200
@@ -0,0 +1,20 @@
+#
+# $Id$
+#
+
+include ..\..\config.nmake
+
+############### no need to modify below this line #########
+
+CFLAGS=/DHAVE_CONFIG_H /I../.. /I../../wiretap \
+	/I$(GLIB_DIR) /I$(GTK_DIR) /I$(GLIB_DIR)/gmodule \
+	/I$(GTK_DIR)\gdk /I$(GTK_DIR)\gdk\win32 \
+	/I$(PCAP_DIR)\include -D_U_="" $(LOCAL_CFLAGS)
+
+OBJECTS=packet-ieee1394.obj 
+
+firewire.dll firewire.exp firewire.lib : packet-firewire.obj ..\plugin_api.obj
+	link -dll /out:firewire.dll packet-firewire.obj ..\plugin_api.obj
+
+clean:
+	rm -f $(OBJECTS) firewire.dll firewire.exp firewire.lib $(PDB_FILE)
diff -u3 -P -r ethereal-0.9.6.orig/plugins/firewire/moduleinfo.h ethereal-0.9.6.1394/plugins/firewire/moduleinfo.h
--- ethereal-0.9.6.orig/plugins/firewire/moduleinfo.h	1970-01-01 02:00:00.000000000 +0200
+++ ethereal-0.9.6.1394/plugins/firewire/moduleinfo.h	2002-09-26 17:56:14.000000000 +0200
@@ -0,0 +1,17 @@
+/* Included *after* config.h, in order to re-define these macros */
+
+#ifdef PACKAGE
+#undef PACKAGE
+#endif
+
+/* Name of package */
+#define PACKAGE "firewire"
+
+
+#ifdef VERSION
+#undef VERSION
+#endif
+
+/* Version number of package */
+#define VERSION "0.0.1"
+
diff -u3 -P -r ethereal-0.9.6.orig/plugins/firewire/packet-ieee1394.c ethereal-0.9.6.1394/plugins/firewire/packet-ieee1394.c
--- ethereal-0.9.6.orig/plugins/firewire/packet-ieee1394.c	1970-01-01 02:00:00.000000000 +0200
+++ ethereal-0.9.6.1394/plugins/firewire/packet-ieee1394.c	2002-10-10 21:28:02.000000000 +0200
@@ -0,0 +1,377 @@
+/* packet-ieee1394.c
+ * Routines for IEEE 1394 (Firewire) dissection
+ * Author: Francois Retief <fgretief@sun.ac.za>
+ *
+ * $Id$
+ *
+ * Ethereal - Network traffic analyzer
+ * By Gerald Combs <gerald@ethereal.com>
+ * Copyright 1998 Gerald Combs
+ *
+ * Copied from WHATEVER_FILE_YOU_USED (where "WHATEVER_FILE_YOU_USED"
+ * is a dissector file; if you just copied this from README.developer,
+ * don't bother with the "Copied from" - you don't even need to put
+ * in a "Copied from" if you copied an existing dissector, especially
+ * if the bulk of the code in the new dissector is your code)
+ *
+ * This program is free software; you can redistribute it and/or
+ * modify it under the terms of the GNU General Public License
+ * as published by the Free Software Foundation; either version 2
+ * of the License, or (at your option) any later version.
+ *
+ * This program is distributed in the hope that it will be useful,
+ * but WITHOUT ANY WARRANTY; without even the implied warranty of
+ * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ * GNU General Public License for more details.
+ *
+ * You should have received a copy of the GNU General Public License
+ * along with this program; if not, write to the Free Software
+ * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
+ */
+
+#ifdef HAVE_CONFIG_H
+# include "config.h"
+#endif
+
+#include "plugins/plugin_api.h"
+#include "moduleinfo.h"
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <gmodule.h>
+
+#include "plugins/plugin_api_defs.h"
+
+#ifndef __ETHEREAL_STATIC__
+G_MODULE_EXPORT const gchar version[] = VERSION;
+#endif
+
+#ifdef NEED_SNPRINTF_H
+# include "snprintf.h"
+#endif
+
+#include <epan/packet.h>
+#include "packet-ieee1394.h"
+
+/* Initialize the protocol and registered fields */
+static int proto_ieee1394 = -1;
+
+static int hf_ieee1394_length = -1;
+static int hf_ieee1394_tag = -1;
+static int hf_ieee1394_channel = -1;
+static int hf_ieee1394_tcode = -1;
+static int hf_ieee1394_sy = -1;
+static int hf_ieee1394_tlabel = -1;
+static int hf_ieee1394_retry = -1;
+static int hf_ieee1394_priority = -1;
+
+/* Initialize the subtree pointers */
+static gint ett_ieee1394 = -1;
+
+/* Other disectors */
+static dissector_handle_t data_handle;
+
+/* ************************************************************************* */
+
+struct isohdr {
+    unsigned short length;
+    unsigned char channel:6, tag:2;
+    unsigned char sy:4, tcode:4;
+};
+
+/* ************************************************************************* */
+
+static void
+process_iso_packet(tvbuff_t *tvb, packet_info *pinfo, proto_tree *tree)
+{
+    tvbuff_t *next_tvb;
+    struct isohdr isoh;
+    int offset = 0;
+	proto_item *ti;
+    proto_tree *ieee1394_tree;
+
+    tvb_memcpy(tvb, (guint8 *)&isoh, offset, sizeof(struct isohdr));
+    isoh.length = g_ntohs(isoh.length);
+
+/* create display subtree for the protocol */
+    ti = proto_tree_add_item(tree, proto_ieee1394, tvb, 0, 4, FALSE);
+    ieee1394_tree = proto_item_add_subtree(ti, ett_ieee1394);
+
+/* add an item to the subtree, see section 1.6 for more information */
+    proto_tree_add_uint(ieee1394_tree,
+        hf_ieee1394_tcode, tvb, offset + 3, 1, isoh.tcode);
+
+    proto_tree_add_uint(ieee1394_tree,
+        hf_ieee1394_channel, tvb, offset + 2, 1, isoh.channel);
+
+    proto_tree_add_uint(ieee1394_tree,
+        hf_ieee1394_tag, tvb, offset + 2, 1, isoh.tag);
+
+    proto_tree_add_uint(ieee1394_tree,
+        hf_ieee1394_sy, tvb, offset + 3, 1, isoh.sy);
+
+    proto_tree_add_uint_format(ieee1394_tree,
+        hf_ieee1394_length, tvb, offset + 0, 2, isoh.length,
+        "Payload length: %u bytes", isoh.length);
+
+    /* Check the data and pass to the appropriate dissector */
+
+    next_tvb = tvb_new_subset(tvb, 4, -1, -1);
+    /* Call the default Data dissector */
+    call_dissector(data_handle, next_tvb, pinfo, tree);
+}
+
+/* ************************************************************************* */
+
+struct async_hdr {
+    unsigned short destid;
+    unsigned char rt:2, tl:6;
+    unsigned char pri:4, tcode:4;
+    unsigned short srcid;
+    unsigned short pktdata1;
+    unsigned long  pktdata2;
+    unsigned long  pktdata3;
+}
+
+static void
+process_iso_packet(tvbuff_t *tvb, packet_info *pinfo, proto_tree *tree)
+{
+    tvbuff_t *next_tvb;
+    struct async_hdr asynch;
+
+    tvb_memcpy(tvb, (guint8 *)&asynch, offset, sizeof(struct async_hdr));
+
+/* create display subtree for the protocol */
+    ti = proto_tree_add_item(tree, proto_ieee1394, tvb, 0, 4, FALSE);
+    ieee1394_tree = proto_item_add_subtree(ti, ett_ieee1394);
+
+    proto_tree_add_uint(ieee1394_tree,
+        hf_ieee1394_tcode, tvb, offset + 3, 1, asynch.tcode);
+
+    proto_tree_add_uint(ieee1394_tree,
+        hf_ieee1394_tlabel, tvb, offset + 2, 1, async.tl);
+
+    proto_tree_add_uint(ieee1394_tree,
+        hf_ieee1394_retry, tvb, offset + 2, 1, async.rt);
+
+    proto_tree_add_uint(ieee1394_tree,
+        hf_ieee1394_priority, tvb, offset + 3, 1, async.pri);
+
+    /* Work in progress: unfinished... */
+
+    /* Check the data and pass to the appropriate dissector */
+
+    next_tvb = tvb_new_subset(tvb, 4, -1, -1);
+    /* Call the default Data dissector */
+    call_dissector(data_handle, next_tvb, pinfo, tree);
+}
+
+
+
+/* Code to actually dissect the packets */
+static void
+dissect_ieee1394(tvbuff_t *tvb, packet_info *pinfo, proto_tree *tree)
+{
+
+/* Set up structures needed to add the protocol subtree and manage it */
+    int offset = 0;
+//    int len = tvb_length(tvb);
+    int tcode = (tvb_get_guint8(tvb, offset + 3) >> 4) & 0xF;
+
+/* Make entries in Protocol column and Info column on summary display */
+	if (check_col(pinfo->cinfo, COL_PROTOCOL))
+        col_set_str(pinfo->cinfo, COL_PROTOCOL, "IEEE 1394");
+
+/* This field shows up as the "Info" column in the display; you should make
+   it, if possible, summarize what's in the packet, so that a user looking
+   at the list of packets can tell what type of packet it is. See section 1.5
+   for more information.
+
+   If you are setting it to a constant string, use "col_set_str()", as
+   it's more efficient than the other "col_set_XXX()" calls.
+
+   If you're setting it to a string you've constructed, or will be
+   appending to the column later, use "col_add_str()".
+
+   "col_add_fstr()" can be used instead of "col_add_str()"; it takes
+   "printf()"-like arguments.  Don't use "col_add_fstr()" with a format
+   string of "%s" - just use "col_add_str()" or "col_set_str()", as it's
+   more efficient than "col_add_fstr()".
+
+   If you will be fetching any data from the packet before filling in
+   the Info column, clear that column first, in case the calls to fetch
+   data from the packet throw an exception because they're fetching data
+   past the end of the packet, so that the Info column doesn't have data
+   left over from the previous dissector; do
+
+	if (check_col(pinfo->cinfo, COL_INFO))
+		col_clear(pinfo->cinfo, COL_INFO);
+   */
+
+    if (check_col(pinfo->cinfo, COL_INFO)) {
+        switch ( tcode ) {
+        case 10:
+            col_set_str(pinfo->cinfo, COL_INFO, "Isochronous Packet");
+            break;
+        default:
+            col_clear(pinfo->cinfo, COL_INFO);
+            break;
+        }
+    }
+
+/* In the interest of speed, if "tree" is NULL, don't do any work not
+   necessary to generate protocol tree item23s. */
+    if ( !tree )
+        return;
+
+    switch ( tcode ) {
+    case 10:
+        process_iso_packet(tvb, pinfo, tree);
+        break;
+    default:
+        /* Unknown packet, display it as Data */
+        call_dissector(data_handle, tvb_new_subset(tvb, 0, -1, -1), pinfo, tree);
+        break;
+    }
+}
+
+/* ************************************************************************* */
+
+const value_string tcode_vals[] = {
+    { 0,    "Write request (quadlet)" },
+    { 1,    "Write request (block)" },
+    { 2,    "Write response" },
+    { 3,    "reserved" },
+    { 4,    "Read request (quadlet)" },
+    { 5,    "Read request (block)" },
+    { 6,    "Read response (quadlet)" },
+    { 7,    "Read response (block)" },
+    { 8,    "Cycle start" },
+    { 9,    "Lock request" },
+    { 10,   "Isochronous data" },
+    { 11,   "Lock response" },
+    { 12,   "reserved" },
+    { 13,   "reserved" },
+    { 14,   "reserved" },
+    { 15,   "reserved" },
+    { 0,    NULL }
+};
+
+/* Register the protocol with Ethereal */
+
+/* this format is require because a script is used to build the C function
+   that calls all the protocol registration.
+*/
+
+void
+proto_register_ieee1394(void)
+{
+
+/* Setup list of header fields  See Section 1.6.1 for details*/
+	static hf_register_info hf[] = {
+#if 0 /* template */
+        { &hf_ieee1394_FIELDABBREV,
+            { "FIELDNAME",           "ieee1394.FIELDABBREV",
+			FIELDTYPE, FIELDBASE, FIELDCONVERT, BITMASK,
+			"FIELDDESCR" }
+		},
+#endif
+        { &hf_ieee1394_length,
+            { "Length", "ieee1394.length",
+              FT_UINT16, BASE_DEC, NULL, 0,
+              "Data Length", HFILL }
+        },
+        { &hf_ieee1394_tag,
+            { "Format Tag", "ieee1394.tag",
+              FT_UINT8, BASE_DEC, NULL, 0,
+              "Isochronous data format tag", HFILL }
+        },
+        { &hf_ieee1394_channel,
+            { "Channel number", "ieee1394.channel",
+              FT_UINT8, BASE_DEC, NULL, 0,
+              "Isochronous channel", HFILL }
+        },
+        { &hf_ieee1394_tcode,
+            { "Transaction code", "ieee1394.tcode",
+              FT_UINT8, BASE_DEC, VALS(tcode_vals), 0,
+              "Transaction code", HFILL },
+        },
+        { &hf_ieee1394_sy,
+            { "Sync code", "ieee1394.sy",
+              FT_UINT8, BASE_DEC, NULL, 0,
+              "Synchronization code", HFILL }
+        },
+        { &hf_ieee1394_tlabel,
+            { "Transaction label", "ieee1394.tlabel",
+              FT_UINT8, BASE_DEC, NULL, 0,
+              "Transaction label", HFILL }
+        },
+        { &hf_ieee1394_retry,
+            { "Retry code", "ieee1394.retry",
+              FT_UINT8, BASE_DEC, NULL, 0,
+              "Asynchronous retry code", HFILL }
+        },
+        { &hf_ieee1394_priority,
+            { "Priority", "ieee1394.priority",
+              FT_UINT8, BASE_DEC, NULL, 0,
+              "Priority", HFILL }
+        },
+	};
+
+/* Setup protocol subtree array */
+    static gint *ett[] = {
+        &ett_ieee1394,
+	};
+
+/* Register the protocol name and description */
+    proto_ieee1394 = proto_register_protocol("IEEE 1394 (Firewire)",
+        "IEEE1394", "ieee1394");
+
+/* Required function calls to register the header fields and subtrees used */
+    proto_register_field_array(proto_ieee1394, hf, array_length(hf));
+	proto_register_subtree_array(ett, array_length(ett));
+}
+
+/* ************************************************************************* */
+
+/* If this dissector uses sub-dissector registration add a registration routine.
+   This format is required because a script is used to find these routines and
+   create the code that calls these routines.
+*/
+void
+proto_reg_handoff_ieee1394(void)
+{
+    dissector_handle_t ieee1394_handle;
+
+    data_handle = find_dissector("data");
+
+    ieee1394_handle = create_dissector_handle(dissect_ieee1394, proto_ieee1394);
+    dissector_add("wtap_encap", WTAP_ENCAP_NULL, ieee1394_handle);
+}
+
+/* ************************************************************************* */
+
+/* Start the functions we need for the plugin stuff */
+#ifndef __ETHEREAL_STATIC__
+G_MODULE_EXPORT void plugin_reg_handoff(void)
+{
+    proto_reg_handoff_ieee1394();
+}
+
+G_MODULE_EXPORT void plugin_init(plugin_address_table_t *pat)
+{
+	/* initialise the table of pointers needed in Win32 DLLs */
+    plugin_address_table_init(pat);
+
+	/* register the new protocol, protocol fields, and subtrees */
+    if (proto_ieee1394 == -1) { /* execute protocol initialization only once */
+        proto_register_ieee1394();
+    }
+}
+#endif
+/* End the functions we need for plugin stuff */
+
+/* ************************************************************************* */
+/* end of file */
diff -u3 -P -r ethereal-0.9.6.orig/plugins/firewire/packet-ieee1394.h ethereal-0.9.6.1394/plugins/firewire/packet-ieee1394.h
--- ethereal-0.9.6.orig/plugins/firewire/packet-ieee1394.h	1970-01-01 02:00:00.000000000 +0200
+++ ethereal-0.9.6.1394/plugins/firewire/packet-ieee1394.h	2003-08-06 13:56:04.000000000 +0200
@@ -0,0 +1,7 @@
+#ifndef __PACKET_IEEE1394_H__
+#define __PACKET_IEEE1394_H__
+
+
+
+#endif /* __PACKET_IEEE1394_H__ */
+/* end of file */
diff -u3 -P -r ethereal-0.9.6.orig/plugins/Makefile.am ethereal-0.9.6.1394/plugins/Makefile.am
--- ethereal-0.9.6.orig/plugins/Makefile.am	2002-07-16 03:04:21.000000000 +0200
+++ ethereal-0.9.6.1394/plugins/Makefile.am	2002-09-26 18:45:38.000000000 +0200
@@ -21,7 +21,7 @@
 # along with this program; if not, write to the Free Software
 # Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA.
 
-SUBDIRS = docsis giop gryphon mgcp
+SUBDIRS = docsis firewire giop gryphon mgcp
 
 plugindir = @plugindir@
 
diff -u3 -P -r ethereal-0.9.6.orig/plugins/Makefile.nmake ethereal-0.9.6.1394/plugins/Makefile.nmake
--- ethereal-0.9.6.orig/plugins/Makefile.nmake	2002-07-16 03:04:21.000000000 +0200
+++ ethereal-0.9.6.1394/plugins/Makefile.nmake	2002-09-26 18:52:43.000000000 +0200
@@ -20,6 +20,11 @@
 	$(MAKE) /$(MAKEFLAGS) -f Makefile.nmake
 	cd .. 
 
+firewire::
+	cd firewire
+	$(MAKE) /$(MAKEFLAGS) -f Makefile.nmake
+	cd ..
+
 giop::
 	cd giop
 	$(MAKE) /$(MAKEFLAGS) -f Makefile.nmake
@@ -39,6 +44,8 @@
 	rm -f plugin_api.obj $(PDB_FILE)
 	cd docsis
 	$(MAKE) /$(MAKEFLAGS) -f Makefile.nmake clean
+	cd ../firewire
+	$(MAKE) /$(MAKEFLAGS) -f Makefile.nmake clean
 	cd ../giop
 	$(MAKE) /$(MAKEFLAGS) -f Makefile.nmake clean
 	cd ../gryphon

--Boundary-00=_BaPM/MMHqJJ8BgL--




