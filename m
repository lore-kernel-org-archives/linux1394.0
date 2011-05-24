Message-ID: <4DDBF3BD.5010102@ladisch.de>
Date: Tue, 24 May 2011 20:06:53 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: libraw1394
References: <4ddbb5db.49c9e60a.09b7.ffffd418SMTPIN_ADDED@mx.google.com>
	<BANLkTi=0iR79AS2j23exyo=7C8bDWPmehw@mail.gmail.com>
In-Reply-To: <BANLkTi=0iR79AS2j23exyo=7C8bDWPmehw@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: lorenzogrespan@users.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

> On Tue, May 24, 2011 at 6:42 AM,  <lorenzogrespan@users.sourceforge.net> wrote:
>> The software that comes with the device (no source code!)
>> requires the kernel module raw1394, which as you certainly
>> know has recently been removed.

It's possible that the software was linked statically to avoid
compatibility problems with different distrubutions.  In that case,
you might be able to convince them to just recompile it with a newer
libraw1394, which would be compatible with all kernels.
Does "ldd theprogram" show any shared libraries?


Regards,
Clemens



