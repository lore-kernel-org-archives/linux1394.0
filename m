Message-ID: <43DAA94C.5090604@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost>	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>	 <1138396623.20521.9.camel@localhost>  <1138397089.20521.11.camel@localhost> <1138399669.20521.19.camel@localhost>
In-Reply-To: <1138399669.20521.19.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 15:17:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
...
>  static int nodemgr_ud_platform_data;
> +static int nodemgr_ne_platform_data;
...

Note another potential problem: Nodemgr does not represent nodes to the 
driver core which do not feature a ROM in General ROM format. [That's 
because so far nodemgr's purpose was to provide driver core interfaces 
for protocol drivers which correspond to certain unit architectures; 
besides fulfilling bus management functions.] Although the kind of nodes 
that your driver is meant to talk to will typically feature such a ROM.

BTW, I still don't comprehend why you need a driver core representation 
of FireWire nodes... :-) I guess time will tell when your project makes 
further progress.
-- 
Stefan Richter
-=====-=-==- ---= ===--
http://arcgraph.de/sr/



