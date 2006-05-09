Message-ID: <44611331.5070403@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: using a linux pc as an ieee1394 device
References: <20060508123726.A7650@mail.macqel.be>
In-Reply-To: <20060508123726.A7650@mail.macqel.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  9 15:12:09 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel@lists.sourceforge.net

Philippe De Muyter wrote:
> I would like to make a linux pc act as a ieee1394 dcam/iidc camera,
> to be able to replay recorded video sequences.  Does such a library or
> program already exist, and if not, are there reasons why it would be
> impossible ?

I don't know what the requirements for IIDC compliance are and if there 
is high-level code readily available. However, libraw1394 lets you
  - add handlers for local Control and Status Registers,
  - add entries to the local configuration ROM,
  - send isochronously,
and more.
-- 
Stefan Richter
-=====-=-==- -=-= -=-=-
http://arcgraph.de/sr/



