MIME-Version: 1.0
Reply-To: dcurran@ti.com
From: "Dominic Curran" <a0214451@dlemailx.itg.ti.com>
Message-Id: <1105186907.mailspinnerdV5.1l@localhost>
Subject: Re: my understanding about isochronous transmission
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan  8 04:23:18 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: linux1394-devel@lists.sourceforge.net

The book is correct.  You must allocate both channel and bandwidth, otherwise undetermined bad things will happen.

e.g. One node is already sending iso on channel 1 (which it has allocated), and your node is plugged in and blindly starts to send on channel 1 without checking/allocating channel with the IRM.  Your host controller would either fail to send your iso 
data or data would be sent and the bus would get messed up.  Either way this scenario does not seem to be good.

IMO, You should not ignore iso resource management. 

Regards
dom

---------Included Message----------
>Date: Sat, 8 Jan 2005 12:19:50 +0100
>From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
>To: <linux1394-devel@lists.sourceforge.net>
>Subject: my understanding about isochronous transmission
>
>Hi,all
>according to the book <<Firewire System Architecture>> 2e, "Node wishing to
>perform isochronous transfers must first obtain an isochronous channel
>number via the CHANNELS_AVAILABLE register", and "isochronous nodes must
>access the BANDWIDTH_AVAILABLE register to request the bandwidth needed to
>perform their isochronous transfers." To my understanding, these two are
>needed for Isochronous Resource Management, BUT not necessary for
>isochronous transmission. In other words, one node can win the isochronous
>arbitration and do some isochronous transfers, even it didnt access the
>CHANNELS_AVAILABLE and BANDWIDTH_AVAILABLE.  Like what I see in raw1394.c,
>in handle_iso_send, nothing is done for "allocation of a channel number and
>bandwidth" before calling the hpsb_send_packet. 
>
>Did I miss anything? I would like to have your feedback / comments, cuz this
>is important for part of my running thesis. 
>Thank you in adv.  
>
>Rgrds,
>Zhang Yuchen
>MSc Student
>Control Engineering Group
>University of Twente
>The Netherlands
> 
>
>
>
>-------------------------------------------------------
>The SF.Net email is sponsored by: Beat the post-holiday blues
>Get a FREE limited edition SourceForge.net t-shirt from ThinkGeek.
>It's fun and FREE -- well, almost....http://www.thinkgeek.com/sfshirt
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>
---------End of Included Message----------





