Subject: Re: Isochronous resource manager interoperability
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030305125020.A8497@morpheus>
References: <3E65ACB7.5070209@animats.com>
	<1046884439.1703.154.camel@stevek>  <20030305125020.A8497@morpheus>
Message-Id: <1046888335.1703.159.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 10:20:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: John Nagle <nagle@animats.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-03-05 at 09:50, Dan Maas wrote:
> * Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> > Also, from what I can tell, it is up to the user space applications
> > under Linux to allocate the requisite resources properly as that is
> > the responsibility of the protocol involved.  Maybe the guys on the
> > audio/video stuff can correct me here.
> 
> Yes, we are just beginning to support this. The current code plays
> fast and loose with isochronous resource allocation (most drivers just
> start chatting without allocating anything)... When we solidify
> support (soon) it will be done in user-space. Either in libiec61883,
> or in libraw1394 (isochronous resource allocation is not specific to
> 61883, right?).

Yes, 61883 is just complying the IEEE 1394 standard.  Even if you come
up with your own streaming protocol, you still need allocate the
appropriate resources.

> 
> Regards,
> Dan
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




