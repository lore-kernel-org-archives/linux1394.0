Message-ID: <45CDBE20.6010602@s5r6.in-berlin.de>
Date: Sat, 10 Feb 2007 13:44:16 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: New juju patch series
References: <59ad55d30702061201j4f31b1fdq512775c39d26af26@mail.gmail.com>
In-Reply-To: <59ad55d30702061201j4f31b1fdq512775c39d26af26@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, zaitcev@redhat.com

Kristian Høgsberg wrote:
> Now let me get that iso receive feature done.

Somebody (or you when you are through with IR) should soon do something
about

static struct pci_driver fw_ohci_pci_driver = {
...
	.suspend = NULL,
	.resume  = NULL,
};

It's a shame that mainline's ieee1394 stack won't suspend and resume
properly before Linux 2.6.21, and maybe there are still problems with
high-level drivers that I didn't test yet. (I only tested sbp2.)

Juju's low level and core should be enabled to suspend and resume before
it gets a lot of suspend/resume unaware high-level code.
-- 
Stefan Richter
-=====-=-=== --=- -=-=-
http://arcgraph.de/sr/



