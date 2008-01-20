Message-ID: <47938A35.2060905@redhat.com>
Date: Sun, 20 Jan 2008 12:51:49 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: giving up on config rom issues (was: [PATCH] ... try to increase
	reconnect_hold)
References: <tkrat.1252198906dd70f1@s5r6.in-berlin.de>
	<4792DF1E.1030305@redhat.com> <47932E89.1010804@s5r6.in-berlin.de>
In-Reply-To: <47932E89.1010804@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Jarod Wilson wrote:
[...]
>> Makes me wonder if the "giving up on config rom" problem might actually turn
>> out to be another case where we just need to wait longer (still haven't got
>> around to looking at that code just yet).
> 
> So far the timings and retry strategy looked fine to me, but it's better
> to have more eyes looking at that.  Maybe there are also issues with bus
> reset while reading the ROM.  However, go look at it with an open mind.
> And a little bit of debug logging should clue us in.

Definitely going in with an open mind, since pretty much all the code is still
new to me. :)

So far, I've traced the failure down to the first read_rom call for index 0 in
read_bus_info_block (in fw-device.c). Tracing further isn't as simple, still
need to figure what all is going on in fw_send_request() and
fw_fill_request(), but probably won't get to that until tomorrow (family
duties beckon :).


-- 
Jarod Wilson
jwilson@redhat.com




