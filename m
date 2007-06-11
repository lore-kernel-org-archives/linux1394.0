Message-ID: <59ad55d30706111426t20fe7cb0m5e1dfdc1ee48ef30@mail.gmail.com>
Date: Mon, 11 Jun 2007 17:26:06 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: optimize gap count with 1394b leaf nodes
In-Reply-To: <466DAB7E.6030504@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.fbf885acd0c22f81@s5r6.in-berlin.de>
	<20070611184822.GA25812@redhat.com>
	<466DAB7E.6030504@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 6/11/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
...
> Some people actually advocate the use of bool for the latter kind of
> variable.  Kristian, would you mind if we start using bool in the
> firewire codebase?

Yeah, bool is nice. I didn't know there was a bool type in the kernel.

> As for the comments:  Since the two members are not part of an API, I
> wouldn't comment themselves but rather the code which uses them, _if_
> there is code which is not sufficiently self-explaining.  E.g. in fw-card.c:

Yeah... also, values that are established in the standards doesn't
need a lot of explanation.  We'll just end up rewriting the standards
badly.

cheers,
Kristian



