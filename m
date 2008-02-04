Message-ID: <47A71F04.3070203@s5r6.in-berlin.de>
Date: Mon, 04 Feb 2008 15:19:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to implement ieee1394_bus_type
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>	<004801c84ed4$6dbec030$493c4090$@com>	<477E4F2F.4020804@s5r6.in-berlin.de>	<009601c84f1a$386b9de0$a942d9a0$@com>	<477EB3C5.4030004@s5r6.in-berlin.de>	<006501c8529e$3ce721f0$b6b565d0$@com>
	<47852FF0.1070609@s5r6.in-berlin.de>
	<004201c86398$c3265ff0$49731fd0$@com>
In-Reply-To: <004201c86398$c3265ff0$49731fd0$@com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

On 1/31/2008, Ben Backx wrote:
>>> ieee1394: Speed probe of node 0-00:1023 yields S200
>>
>> Is S200 correct?
> 
> I'm afraid not, gscanbus is telling me S400.

Could be an S200 link on a S400 PHY.  But it's probably rather a glitch
in nodemgr's speed probe (new bus reset during probing, or whatever) and
hopefully recoverable.

>> Directory 001287003400b92 belongs to the node, and the other 001287*
>> directory should be 001287003400b92-0 which would be the first (and
>> only) unit directory discovered in the node's root directory.  BTW,
>> there are also symlinks in /sys/class/ieee1394/ which point to unit
>> directory devices (and in /sys/class/ieee11394_node/ which point to node
>> devices).
> 
> Ok, you kinda lost me here.
> Yes, there are the 2 directories (001287003400b92 and 001287003400b92-0),
> but what's the difference between the node and unit directory? (pardon me if
> this is a stupid question)

There is a saying that there aren't stuped questions, only stupid answers...

The configuration ROM format is defined in IEEE 1212, of which IEEE 1394
is an implementation.  (Hence IEEE 1394 and further protocol specs, so
called "unit architectures", add further semantic definitions on top of
IEEE 1212.)  "Unit directory" is a part of the config ROM.  There is
always one root directory, and 0..n unit directories (almost always only
1 unit directory).

The unit directory describes a functionality of the node.  For example,
FireWire storage devices feature 1 or more unit directories as per the
SBP-2 spec.  Such a unit directory contains for example a register
address to which a PC can direct its management requests (SBP-2 login etc.).

AFAIK the AV/C set of specifications also define unit architectures and
respective unit directories, as does the IIDC spec.

There may be further subdirectories beneath unit directories.

The nodemgr creates instances of node_entry for each node with
recognizable config ROM, and instances of struct unit_directory for each
unit directory found on a node.  Linux1394 high-level drivers can be
bound to such unit_directory instances.
-- 
Stefan Richter
-=====-==--- --=- --=--
http://arcgraph.de/sr/



