Message-ID: <463A1CD3.2060200@redhat.com>
Date: Thu, 03 May 2007 13:33:07 -0400
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [git pull] New firewire stack
References: <200705030004.l4304l8h012587@turbo.physics.adelaide.edu.au>
	<46399BDE.4040605@s5r6.in-berlin.de>
	<20070503114854.GA12731@suse.de>
	<4639E3FC.8060107@s5r6.in-berlin.de>
	<20070503163442.GK3531@stusta.de>
In-Reply-To: <20070503163442.GK3531@stusta.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@stusta.de>
Cc: linux-kernel@vger.kernel.org, Jonathan Woithe <jwoithe@localhost>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Olaf Hering <olh@suse.de>, akpm@linux-foundation.org, linux1394-devel@lists.sourceforge.net, torvalds@linux-foundation.org

Adrian Bunk wrote:
>> | An advantage of changing the names is that they are now prefixed.
>>
>> Is the opportunity to clean up module names compelling enough, vs. (the
>> wish for) minimized trouble with scripts which refer to module names?
>> ...
> 
> How big is the trouble actually?

Exactly.  In Fedora we've just added a fw-sbp2 case to mkinitrd, it's only a 
couple of lines of extra shell code:

     elif [ "$modName" = "fw-sbp2" ]; then
         findmodule fw-core
         findmodule fw-ohci
         modName="fw-sbp2"

and that's the extent of the changes.  The sbp2 case for the old drivers is 
still in there and in the end mkinitrd works with either stack.

Kristian




