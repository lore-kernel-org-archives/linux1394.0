Message-ID: <fd8d0180602050212jd3a5656h@mail.gmail.com>
From: Francois Barre <francois.barre@gmail.com>
Subject: Re: firewire disk write speeds
In-Reply-To: <43E473A3.8080207@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <43D426CE.2070803@snet.net> <43DA8B63.8040202@s5r6.in-berlin.de>
	 <43DACB11.1070808@snet.net> <43DB3657.3000504@s5r6.in-berlin.de>
	 <43DE73CE.9030203@snet.net> <43DE742F.3020803@snet.net>
	 <43DE8EEB.3090708@s5r6.in-berlin.de> <43E389B3.1000607@snet.net>
	 <43E473A3.8080207@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 02:19:12 2006
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

[moved from 1394-user]
> I guess there were also "aborting sbp2 command" in the log before the
> device was offlined.

BTW, speaking of "aborting sbp2 command", is there a way to make this
message more verbose, I mean to log more stuff in
sbp2.c:sbp2scsi_abort ?
I studied the func, and thought it could be interresting to trace the
behaviour after the initial message (all the recovery stuff after),
but I would like to know if there would be interesting data to show up
from, let's say, SCpnt, actual command type (read ? write ?), fetch
agent reset status, time for recovery, actual command queue for the
driver, extra infos on pending commands...
Generally speaking, I think it could be relevant to show up how the
code manages -or not- to handle a read or write error from devices, I
guess.
I beg all of you pardon, but I'm pretty new to sbp2 and 1394 code,
however I would wish to investigate more on it...

Thanks for any infos that could be interesting.



