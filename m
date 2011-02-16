Message-ID: <4D5B9D23.40300@ladisch.de>
Date: Wed, 16 Feb 2011 10:47:15 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: prevent iso completion callbacks after
	context stop
References: <4D46933D.5050609@ladisch.de>
	<4D4FB7C8.7090501@ladisch.de>	<4D4FB7F6.8000801@ladisch.de>
	<4D53B412.9020201@ladisch.de>	<4D5928AA.4060609@ladisch.de>
	<20110214224106.GQ17349@redhat.com>	<4D5A3819.2030105@ladisch.de>
	<20110215093627.701129ce@stein>	<4D5B999B.6050007@ladisch.de>
	<20110216094112.GC15327@ltw.loris.tv>
In-Reply-To: <20110216094112.GC15327@ltw.loris.tv>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Cc: linux1394-devel@lists.sourceforge.net

Adrian Knoth wrote:
> On Wed, Feb 16, 2011 at 10:32:11AM +0100, Clemens Ladisch wrote:
> > To prevent the iso packet callback from being called after
> > fw_iso_context_stop() has returned, make sure that the
> > context's tasklet has finished executing before that.
> 
> I wonder if this could help with FFADO's termination bug.

In theory, the firewire-cdev interface should not be affected because
that code does not access the context in its callback, and the cdev
events are asynchronous anyway.


Regards,
Clemens



