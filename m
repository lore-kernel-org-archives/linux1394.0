Message-ID: <4B27E83D.6060302@s5r6.in-berlin.de>
Date: Tue, 15 Dec 2009 20:49:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/4] firewire: core: rename address handler lookup
	functions
References: <4B274305.905@ladisch.de> <4B27437A.3030800@ladisch.de>
In-Reply-To: <4B27437A.3030800@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Rename the address handler lookup functions for what their purpose is,
> not how they are implemented.

The current names /are/ according to function, not just to implementation.

> This prepares for the following patch which adds more logic to these
> functions.

fw_device matching would change the semantics of the functions indeed.
(But as mentioned in the other reply, fw_device matching is not useful
for existing software and would even be detrimental after patch 4/4.)
-- 
Stefan Richter
-=====-==--= ==-- -====
http://arcgraph.de/sr/



