Subject: building libraw
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1045870464.3484.2519.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 21 15:35:17 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

I think I'm missing something here.  I downloaded the latest libraw from
svn so that I could try out some rawiso stuff with satsend/satget, but
when I run autogen.sh, I get an error about it not being able to find
ltmain.sh and configure.in.

I'm a bit of a newbie regarding autoconf/automake stuff so any help is
greatly appreciated.  Below is the output from autogen.sh:

I am going to run ./configure with no arguments - if you wish 
to pass any to it, please specify them on the ./autogen.sh command line.
/usr/bin/m4: configure.in: No such file or directory
automake: configure.ac: installing `./install-sh'
automake: configure.ac: installing `./mkinstalldirs'
automake: configure.ac: installing `./missing'
configure.ac: 142: required file `./ltmain.sh' not found
automake: Makefile.am: installing `./COPYING'
autoconf: configure.in: No such file or directory
./autogen.sh: ./configure: No such file or directory


Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




