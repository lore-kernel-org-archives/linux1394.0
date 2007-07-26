From: Erik Schanze <schanzi_@gmx.de>
Subject: Re: Bug#432614: dvgrab doesn't work on Debian since Linux 2.6.22
Date: Thu, 26 Jul 2007 20:10:28 +0200
References: <200707252320.36169.schanzi_@gmx.de>
	<200707251455.29457.dan@dennedy.org>
	<46A7EBC3.60305@s5r6.in-berlin.de>
In-Reply-To: <46A7EBC3.60305@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200707262010.28973.schanzi_@gmx.de>
Reply-To: Erik Schanze <eriks@debian.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Dan Dennedy <dan@dennedy.org>, linux1394-user@lists.sourceforge.net, 432614-forwarded@bugs.debian.org

Hi Stefan,

Thank you for your and Dan's quick answer.

Stefan Richter <stefanr@s5r6.in-berlin.de>:
> > On Wednesday 25 July 2007 2:20:35 pm Erik Schanze wrote:
> >> Running dvgrab on kernel 2.6.21 works with this warning in syslog:
> >> " kernel: raw1394: WARNING - Program "dvgrab" uses unsupported
> >>      isochronous request types which will be removed in a next
> >> kernel release
> >>   kernel: raw1394: Update your software to use libraw1394's newer
> >>      interface"
> >
> > Well, then that's a really old version of dvgrab.
>
> Note:  These unsupported functions have been removed in kernel
> 2.6.23-rc1.
>
In the next version after integrating the new stack?
Uh, what a quick remove.


> If there are very good reasons to bring them back (I wouldn't know of
> any), please speak up so that I can send a reverting patch to Linus
> in time.
>
As far as I understand, it is the only chance for a working dvgrab in 
Debian at the moment. It would be nice if one could delay the removal 
until the stack is well prooven and a propper libraw1394 has been 
released.

Could you please stand up for delaying the removal?


Kindly regards,

Erik


-- 
 www.ErikSchanze.de *********************************************
 Bitte keine HTML-E-Mails! No HTML mails, please! Limit: 100 kB *
        - Linux-Info-Tag in Dresden, 3. November 2007           *
             Info: http://www.linux-info-tag.de/                *



