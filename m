Date: Sun, 9 Mar 2014 03:25:15 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Revive existing device even if its still running.
Message-ID: <20140309032515.2369d781@stein>
In-Reply-To: <a38e1d1ad5751162b0bdb1c7947f6339@gatzka.org>
References: <49486ab38a74f595847c06001fa03256@gatzka.org>
	<1394271824-8802-1-git-send-email-stephan.gatzka@gmail.com>
	<a38e1d1ad5751162b0bdb1c7947f6339@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

On Mar 08 Stephan Gatzka wrote:
> that's the patch that helped me to overcome the most prevalent problems 
> with the device stuff. As already noted, it looks like a work around.

It is not a workaround but a valid fix.  Additional fixes will be required
though:
  - As I noted on Friday, the comparison of GUIDs between a new fw_device
    and all existing card children needs to be made atomic with addition
    of the new device as card child, and must be serialized against
    removal of card children.
  - There is currently a small window during which a preexisting child of
    the card with same GUID as the new fw_device is not GONE or RUNNING
    but INITIALIZING.
  - If we revive a preexisting child of the card with same GUID as the new
    fw_device, we should not "update" but "refresh" it (i.e. check whether
    its Configuration ROM has changed in the meantime).
  - fw_workqueue needs to be non-reentrant; this has been fixed upstream by
    Tejun's patch now.
I will merge your fix and implement fixes for the remaining three items as
time permits.
-- 
Stefan Richter
-=====-====- --== -=--=
http://arcgraph.de/sr/



