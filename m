Message-ID: <4F29997D.20101@redhat.com>
Date: Wed, 01 Feb 2012 11:58:53 -0800
From: Andy Grover <agrover@redhat.com>
MIME-Version: 1.0
Subject: Re: 1394 sbp-2 target mode
References: <4F29934B.2040904@redhat.com> <4F29951D.6070608@bootc.net>
In-Reply-To: <4F29951D.6070608@bootc.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: linux1394-devel@lists.sourceforge.net, target-devel <target-devel@vger.kernel.org>

On 02/01/2012 11:40 AM, Chris Boot wrote:
> On 01/02/2012 19:32, Andy Grover wrote:
>> You said a few months ago you may be working on this?
>>
>> Let me know if I can help test :)
>>
>> Regards -- Andy
> 
> Andy,
> 
> Yes I have been working on this on and off, but not for a while. Not
> being the world's biggest expert on kernel programming I bit off more
> than I could chew! I've been meaning to pick it up again now that the
> USB gadget target driver exists.
> 
> I would really appreciate some help to get this going again, to be
> honest. Is there a good way to get some collaboration going on this?

clone this:

git://git.kernel.org/pub/scm/linux/kernel/git/nab/lio-core.git

this has usb-gadget fabric applied, so you can reference it.

hack on it, and post a dev repo somewhere like github?

Regards -- Andy



