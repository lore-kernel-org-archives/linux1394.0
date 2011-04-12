Message-ID: <4DA3E931.8000405@ladisch.de>
Date: Tue, 12 Apr 2011 07:54:57 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3] firewire: sbp2: use target-specific CDB size
References: <4DA2B3DC.7010104@ladisch.de>	<4DA2B406.4080305@ladisch.de>	<20110411152335.54a76e52@stein>	<4DA3215A.6040101@ladisch.de>
	<20110411220237.44d0b0a2@stein>
In-Reply-To: <20110411220237.44d0b0a2@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> [...]
> Anyhow.  Even if your understanding of the spec is what the spec writers
> really meant,
>   1. it does not guarantee that we will get sufficiently large ORB_size
>      values in real-world Configuration ROMs (instead, the sensible
>      assumption is that devices with garbage in the ROM exist),
>   2. shost->max_cmd_len is just an initiator port limit.  Command set
>      specific target port/ LU limits are dealt with at higher levels,
>      i.e. by SCSI core and SCSI command set drivers, starting with
>      evaluation of the INQUIRY response.

Okay then.


Regards,
Clemens




