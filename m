Message-ID: <442EC2F0.401@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/3] sbp2: add read_capacity workaround for iPod
References: <tkrat.3875542d0b42efd5@s5r6.in-berlin.de> <tkrat.f5646fc94d2b5fc1@s5r6.in-berlin.de> <tkrat.6ede61622c4a1c6b@s5r6.in-berlin.de>
In-Reply-To: <tkrat.6ede61622c4a1c6b@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  1 10:16:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>, Mathieu Chouquet-Stringer <ml2news@free.fr>

I wrote on 2006-03-19:
> +	/* Apple iPod, 4th generation (iPod Photo with 1394 + USB) */ {
> +		.firmware_revision	= 0x0a2700,
> +		.model_id		= 0x00007e,
> +		.workarounds		= SBP2_WORKAROUND_FIX_CAPACITY,
>  	}
>  };

Rather unsurprisingly, more iPod models seem to be affected. Here was a 
model_id of 0x2e reported. It's an iPod mini.
https://bugzilla.redhat.com/bugzilla/show_bug.cgi?id=187409

I am not sure how to proceed. Add a second entry? Or remove the 
distinction by model_id? Alas I don't have a working Mac to check which 
firmware_revision would be reported by Macs in target disk mode. I don't 
think there are other SBP-2 devices made by Apple.
-- 
Stefan Richter
-=====-=-==- -=-- ----=
http://arcgraph.de/sr/



