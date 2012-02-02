Message-ID: <4F2B0DE9.1040609@redhat.com>
Date: Thu, 02 Feb 2012 14:27:53 -0800
From: Andy Grover <agrover@redhat.com>
MIME-Version: 1.0
Subject: Re: 1394 sbp-2 target mode
References: <4F29934B.2040904@redhat.com> <4F29951D.6070608@bootc.net>
	<4F29997D.20101@redhat.com> <4F2A64EF.3000700@bootc.net>
	<4F2B01DF.5000003@redhat.com> <4F2B0929.1050009@bootc.net>
In-Reply-To: <4F2B0929.1050009@bootc.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: linux1394-devel@lists.sourceforge.net, target-devel <target-devel@vger.kernel.org>

On 02/02/2012 02:07 PM, Chris Boot wrote:
> Basically, you can create a target, create SBP-2/3 units within it and
> add LUNs to it. Inititators can see those and login to them, but then
> stall (and time out) when it comes to actually sending SCSI commands to it.

Wow, this is pretty far along!

-- Andy



