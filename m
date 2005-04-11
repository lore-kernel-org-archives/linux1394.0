Message-ID: <425AA9C8.1070308@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: question about ConfigurationRom
References: <200504111306.j3BD6nq19864@netlx010.civ.utwente.nl>
In-Reply-To: <200504111306.j3BD6nq19864@netlx010.civ.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 11 09:46:31 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Zhang Yuchen wrote:
> about the ConfigurationRom, I have one silly question: Is it implemeted in
> registers on Firewire board (I am only talking about Firewire PCI board for
> PC), or in software? 
> Or partly in hardware, partly in software?

Check chapter 5 of the OHCI 1.1 spec, especially section 5.5.

> And in which occasions, the ConfigurationRom is used?

Application software and system software on remote nodes and on the 
local node read it whenever they need to find out the node's 
capabilities. I think this includes the locally running nodemgr.

> How does the software keep the ConfigurationRom updated?

The ieee1394 base driver sets an initial ROM and adds pre-configured 
extra ROM entries (only the IP 1394 entry at the moment). User-space 
software is able to modify the ROM through libraw1394.
-- 
Stefan Richter
-=====-=-=-= -=-- -=-==
http://arcgraph.de/sr/



