Message-ID: <463B6ED0.8030702@s5r6.in-berlin.de>
Date: Fri, 04 May 2007 19:35:12 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: driver stack To-Do items
References: <463B0056.7080306@s5r6.in-berlin.de> <463B559C.9010809@ai.sri.com>
In-Reply-To: <463B559C.9010809@ai.sri.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, libdc1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, linux1394-devel@lists.sourceforge.net

(added Cc: libdc1394-devel)

Kurt Konolige wrote:
> Many folks use video1394 in their research as direct and easy access to 
> uncompressed video from FW cameras.  The question is, are all of 
> video1394's features now handled by libdc1394?
> 
> Cheers --Kurt
> 
> Stefan Richter wrote:
>> I wanted to call this post "Juju To-Do items" at first, but this list is
>> rather about what has to be done to pull the mainline stack out of
>> production, not exactly about how to put Juju (the new alternative
>> stack) into production.
>> 
>> In no particular order:
[...]
>> 2) accommodate video1394 users
>> 
>> Kristian did a libdc1394 port and it has been picked up by Damien.
>> 
>> What else is needed by video1394 users?  I believe direct access of
>> video1394 is only done in unpublished in-house applications which can
>> either stick with the old stack based on long-term supported distributor
>> kernels or Adrian Bunk's kernel, or could port to Juju if they like
>> Juju's new features.
[...]

Unless their cameras happen to implement IIDC, I have doubts that these
people can or want use libdc1394 or a higher-level library on top of
libdc1394.  Hence my question to video1394 users what they need.  Of
course a detailed answer can only be found by looking at video1394's and
at Juju's ABI.  Kristian posted an overview some time ago, which I don't
find at the moment.  (But then, the ABI should probably be used through
libraries rather than directly.)

If libdc1394 doesn't help these people, they are stuck with the two
alternatives I mentioned --- keep older* kernels running if/when the
current stack was removed from mainline, or port to a new API --- or
have to look into other possibilities, in decreasing order of feasibility:
  - tell us to keep the old stack in mainline until... when?
  - maintain the old stack out of mainline
  - add a video1394 compatible driver to the new stack (out of mainline,
    or try to submit to mainline, subverting the goal of cutting the
    kernel's FireWire ABIs down to a reasonable number, which is One)

--------
*) "Older" kernels does not necessarily mean unmaintained kernels.
Distributors offer long-term support, and as mentioned, Adrian Bunk
maintains a stable kernel tree.

Incidentally, certain long-term supported, enterprise oriented
distributions have FireWire support in their kernels _disabled_ for some
reasons.  Among else, this lead to the situation that we are now looking
into migration to a new FireWire stack.  :-)
-- 
Stefan Richter
-=====-=-=== -=-= --=--
http://arcgraph.de/sr/



