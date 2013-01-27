Message-ID: <51054373.8030902@gmail.com>
Date: Sun, 27 Jan 2013 16:10:43 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: Re: [PATCH] Cancel transaction after timeout.
References: <e89e21ae537c4999a5d668045aaf994b@kabelmail.de>
	<1358614802-22588-1-git-send-email-stephan.gatzka@gmail.com>
	<20130127153449.009ed237@stein>
In-Reply-To: <20130127153449.009ed237@stein>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


> Could you tell us whether you actually observed such deadlocks, and if so,
> with which OHCI-1394 chips, and whether this patch made these OHCIs
> fully work for you?
>

We use TSB41BA3 a-d and yes, this patch prevents the deadlock situation. 
As Ralf Moder already explained a bit earlier, we face this problem when 
starting a lot (up to 30) of similar device simultaneously.

Stephan



