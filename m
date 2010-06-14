Message-ID: <4C1621E6.6080209@ladisch.de>
Date: Mon, 14 Jun 2010 14:34:46 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: firewire-cdev extensions: multi-channel reception
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
	<4C14F345.1030404@s5r6.in-berlin.de>
In-Reply-To: <4C14F345.1030404@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> 1.) Should we add multi-channel reception now?

I'd think the main use case for multi-channel reception is working
around the limited number of receive contexts.  This could be done
transparently if the driver automatically uses multi-channel mode when
it runs out of hardware contexts.  However, this works only if all
clients use buffer-fill mode and if they let the kernel handle the
(shared) packet memory, i.e., this would require a somewhat different
iso reception API.


Regards,
Clemens



