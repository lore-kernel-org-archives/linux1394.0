Subject: Re: Fwd: Dropped ISO Packets
From: Andy Wingo <wingo@pobox.com>
In-Reply-To: <5F27E623-B7E8-42FE-A091-34D1FF64B0A1@cs.yorku.ca>
References: <CEDAB32C-F6D3-4B3B-AB9A-6A4B0194D1C7@cs.yorku.ca>
	 <5F27E623-B7E8-42FE-A091-34D1FF64B0A1@cs.yorku.ca>
Message-Id: <1133345546.13759.59.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 30 02:13:01 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Andrew,

FWIW, if I have ISO capture running and for whatever reason I can't
actually read out the packets, I get these messages. (For example, this
used to happen in my program when using the old raw1394 API, and the
thread that read out packets would block on something for a while.) But
these warnings would come fast and furious, which overloaded my syslog
and crippled the machine until I could manage to kill the prog from
another terminal.

If your in data rate is so high that a momentary hangup causes these
messages to start coming, it could be that the additional load involved
in processing these messages makes it impossible to recover. I don't
know the details of your setup but if I were you I would patch out those
log messages and see if it makes a difference. If it does the proper
solution is to use the printk_ratelimit() api -- I wanted to work up a
patch for that, but I fixed my program instead, which made me lose
interest. It is still a minor annoyance though e.g. when debugging with
gdb.

Regards,
-- 
Andy Wingo
http://wingolog.org/




