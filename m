Message-ID: <4A8D76F4.1010809@s5r6.in-berlin.de>
Date: Thu, 20 Aug 2009 18:16:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: linux1394.org
References: <20090804155426.GV10404@ltw.loris.tv>
	<9A3C6C675A5C783E9251E0BE@[10.0.0.199]>
In-Reply-To: <9A3C6C675A5C783E9251E0BE@[10.0.0.199]>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenneth Porter <shiva@sewingwitch.com>
Cc: linux1394-devel@lists.sourceforge.net

Kenneth Porter wrote:
> I'm about to embark on a project that will likely use libraw1394 and I was 
> hoping to start going through the documentation.
> 
> <http://ieee1394.wiki.kernel.org/index.php/Libraries#libraw1394>
> 
> That shows the docs hosted at <http://www.linux1394.org/doc/libraw1394/>. 
> Is there a mirror somewhere?

Well, lets see if linux1394.org will come back eventually.  In the 
meantime there is of course 
http://web.archive.org/web/*/http://www.linux1394.org which happens to 
carry libraw1394 v1.1.0's documentation.  This /might/ even be the one 
which was last seen on linux1394.org since these pages weren't refreshed 
for each incremental libraw1394 release.

> Alternatively, my CentOS 5 distro has v1.2.0 of libraw1394.sgml, which 
> appears to be Docbook. Is that reasonable to start with? (I'm not using C5 
> for my deployment, it's just what's on my fileserver. The actual deployment 
> will be on a small embedded device.)

As you can see in Dan's gitweb, a libraw1394.sgml with a
     <subtitle>version 1.2.0</subtitle>
is either most recent or at most two commits behind:
http://dennedy.org/cgi-bin/gitweb.cgi?p=dennedy.org/libraw1394.git;a=history;f=doc/libraw1394.sgml
So CentOS' libraw1394.sgml should be good to get started.

Also look at the inline documentation in 
/usr/include/libraw1394/raw1394.h as a function reference. 
libraw1394.sgml is not 100% in sync with the latest API changes.  It 
doesn't contain raw1394_read_cycle_timer yet, and maybe other minor updates.
-- 
Stefan Richter
-=====-==--= =--- =-=--
http://arcgraph.de/sr/



