From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Isochronous resource manager interoperability
Message-ID: <20030305125020.A8497@morpheus>
References: <3E65ACB7.5070209@animats.com> <1046884439.1703.154.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1046884439.1703.154.camel@stevek>; from kinnebergsteve@acmsystems.com on Wed, Mar 05, 2003 at 09:13:55AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 09:51:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: John Nagle <nagle@animats.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> Also, from what I can tell, it is up to the user space applications
> under Linux to allocate the requisite resources properly as that is
> the responsibility of the protocol involved.  Maybe the guys on the
> audio/video stuff can correct me here.

Yes, we are just beginning to support this. The current code plays
fast and loose with isochronous resource allocation (most drivers just
start chatting without allocating anything)... When we solidify
support (soon) it will be done in user-space. Either in libiec61883,
or in libraw1394 (isochronous resource allocation is not specific to
61883, right?).

Regards,
Dan



