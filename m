MIME-Version: 1.0
Date: Fri, 2 Dec 2011 09:02:07 +0800
Message-ID: <CACVXFVP1QtpksnKZjrJhd6k0yVOF_BGuy1O=+7DWvRCkW700MA@mail.gmail.com>
Subject: [BUG] Firewire nonfunctional after suspend on dell Latitude XT3
From: Ming Lei <tom.leiming@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

Hi,

On 3.2 -rc2,  firewire HDD. can't be recognized on our test machine after
system sleep, and the below failure messages were dumped:

[  372.989761] firewire_ohci: Register access failure - please notify
linux1394-devel@lists.sf.net
[  373.005783] firewire_core: skipped bus generations, destroying all nodes

For detailed information about the bug, please see the link[1].

Any tests or further information about the issue, please feel free to let me
know and I'd like to do and provide it.


[1], https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688/comments/4


thanks,
-- 
Ming Lei



