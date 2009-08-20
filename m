From: Julian Stecklina <jsteckli@os.inf.tu-dresden.de>
Subject: Re: linux1394.org
Date: Thu, 20 Aug 2009 18:08:45 +0200
Message-ID: <87vdkifoxe.fsf@monat.inf.tu-dresden.de>
References: <20090804155426.GV10404@ltw.loris.tv>
	<9A3C6C675A5C783E9251E0BE@[10.0.0.199]>
Mime-Version: 1.0
Sender: news <news@ger.gmane.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Kenneth Porter <shiva@sewingwitch.com> writes:

> I'm about to embark on a project that will likely use libraw1394 and I was 
> hoping to start going through the documentation.
>
> <http://ieee1394.wiki.kernel.org/index.php/Libraries#libraw1394>
>
> That shows the docs hosted at <http://www.linux1394.org/doc/libraw1394/>. 
> Is there a mirror somewhere?
>
> Alternatively, my CentOS 5 distro has v1.2.0 of libraw1394.sgml, which 
> appears to be Docbook. Is that reasonable to start with? (I'm not using C5 
> for my deployment, it's just what's on my fileserver. The actual deployment 
> will be on a small embedded device.)

Depending on the demands of your usecase, I would suggest using the
firewire-cdev interface directly. It is actually quite easy to do
so. The documentation is currently hidden in the corresponding header
file linux/firewire-cdev.h, which should be installed by a recent kernel
headers package.

Regards,
-- 
"Actually I made up the term "object-oriented", and I can tell you I
did not have C++ in mind." - Alan Kay (OOPSLA 1997 Keynote)




