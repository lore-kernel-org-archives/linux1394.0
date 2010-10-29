Message-ID: <4CCABD3B.1050104@s5r6.in-berlin.de>
Date: Fri, 29 Oct 2010 14:25:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: RFC: (not) cancelling packets
References: <4CC55099.1060602@ladisch.de> <4CCA7F19.2050509@ladisch.de>
In-Reply-To: <4CCA7F19.2050509@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> So we always have to keep the fw_packet around until the controller has
> handled its DMA descriptor; in other words, cancel_packet should be
> changed to wait_for_packet_completion or something like that.

Agreed.

...
> 4) In sbp2_cancel_orbs, which is called from sbp2_send_management_orb,
>    sbp2_login, sbp2_reconnect, and sbp2_scsi_abort.  Waiting for the
>    request packet to complete should be possible, except perhaps for the
>    last one, but I don't know too much about SBP or the SCSI API.

sbp2_scsi_queuecommand is the only driver method which is called in atomic
context, and it doesn't take part in the fw_cancel_transaction madness.  The
other methodss, including sbp2_scsi_abort, can sleep.
-- 
Stefan Richter
-=====-==-=- =-=- ===-=
http://arcgraph.de/sr/



