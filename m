From: Erik Schanze <schanzi_@gmx.de>
Subject: Re: Bug#432614: dvgrab doesn't work on Debian since Linux 2.6.22
Date: Thu, 26 Jul 2007 21:08:09 +0200
References: <200707252320.36169.schanzi_@gmx.de>
	<200707262010.28973.schanzi_@gmx.de>
	<200707261144.17272.dan@dennedy.org>
In-Reply-To: <200707261144.17272.dan@dennedy.org>
MIME-Version: 1.0
Message-Id: <200707262108.09840.schanzi_@gmx.de>
Reply-To: Erik Schanze <eriks@debian.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, 432614-forwarded@bugs.debian.org, linux1394-user@lists.sourceforge.net

Hi Dan,

Dan Dennedy <dan@dennedy.org>:
> On Thursday 26 July 2007 11:10:28 am Erik Schanze wrote:
> > Stefan Richter <stefanr@s5r6.in-berlin.de>:
> > > If there are very good reasons to bring them back (I wouldn't
> > > know of any), please speak up so that I can send a reverting
> > > patch to Linus in time.
> >
> > As far as I understand, it is the only chance for a working dvgrab
> > in Debian at the moment. It would be nice if one could delay the
> > removal until the stack is well prooven and a propper libraw1394
> > has been released.
>
> The deprecated raw1394 isochronous API and the new stack are 2
> different things. However, the new stack naturally does not implement
> the deprecated API.
>
Ah. I understood.
The deprecated isochronous API is not needed for dvgrab in Debian, 
because I packed version 2.1 last week.
But dvgrab needs a /dev/raw1394 device, that the kernel 2.6.23 will
only provide via new firewire stack and (unreleased) new libraw1394, 
right?

> > Could you please stand up for delaying the removal?
>
> If I did not mention it on the linux1394 mailing list (I thought I
> did)... in light of the new firewire stack, maybe we should not
> actually remove any deprecated items in the ieee1394 stack and just
> let them go away when ieee1394 is completely removed.
>
If I understand it right, the deprecated items could be removed for
dvgrab 2.1, but old firewire stack should be enabled until the new
libraw1394 for it was released.
Is this correct?


Kindly regards,

Erik


-- 
 www.ErikSchanze.de *********************************************
 Bitte keine HTML-E-Mails! No HTML mails, please! Limit: 100 kB *
        - Linux-Info-Tag in Dresden, 3. November 2007           *
             Info: http://www.linux-info-tag.de/                *



