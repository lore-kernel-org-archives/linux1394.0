Date: Tue, 17 Apr 2012 23:55:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120417235524.2ab17063@stein>
In-Reply-To: <4F8DD20E.1060005@canonical.com>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein> <4F8DD20E.1060005@canonical.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Ayan George <ayan.george@canonical.com>
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sf.net, Anael <anael@free-h.org>

On Apr 17 Ayan George wrote:
> What is a preferred way to gather and submit debugging messages?
> 
> I've tried setting debug to -1 and 15 to no avail.

First of all, check with "cat /sys/module/firewire_ohci/parameters/debug"
whether the setting really went were it belonged.

The flag 8 (log busReset IRQ events) is only effective if set before the
driver is bound to the controller, for example if specified already in
"modprobe firewire-ohci debug=xyz".

All other debug flags can also be switched on while the controller is
already in operation.

All flags, including 8, can be switched off during operation by writing a
number without the respective bits
to /sys/module/firewire_ohci/parameters/debug.

Only root can write this sysfs file with "echo xyz >
/sys/module/firewire_ohci/parameters/debug".  A normal user cannot do so,
not even with "sudo" (because the shell which runs sudo, not the command
that is being run by sudo, opens the file to which the ">" redirection
points).  Still, "sudo" can be used for example together with dd like in
my previous post.

So that's about changing the debug parameter.  Now about the expected
effect:

I no devices are connected to the FireWire controller, you should only get
a few messages when the driver is loaded, and if flag 4 was specified,
every 64 seconds due to a controller timer interrupt.

If you have one or several FireWire devices attached, you should get some
or many messages, depending on which debug flags are switched on and what
kind of I/O is being performed.

If you don't get any messages at all --- regardless whether is anything
plugged in or not --- the controller does not work.

Maybe you do get messages, but where to collect them?  Well, the "dmesg"
command should give you all recent messages, as many as fit into the
kernel's log buffer.  The log buffer size can be configured before kernel
compilation, but I would expect distributor kernels to come preconfigured
with a useful log buffer size already.

Another possibility is to switch to a text console (usually by
[Ctrl][Alt][F1] or other F? keys), log in as root, enter "dmesg -n 7".
This will cause all kernel messages to show up at this and every other
text console.

On some distributions, one text console is already configured to always
show the kernel log.  On my Gentoo installation, this is the console which
is shwon by [Ctrl][Alt][F12].

Furthermore, usually syslogd is configured to receive all or most kernel
messages and write them into one of the files in /var/log/.  On many
distributions, this is /var/log/messages.

Finally, there are means for remote logging via serial port, parport,
Ethernet, USB, or even FireWire.  Remote logging via Ethernet is
accomplished by the "netconsole" kernel driver.  On a second PC, syslogd
needs to be configured to listen for such netconsole transmissions.

If you finally got kernel messages in one way or another, best post them
as plain text to the mailinglist.  The linux1394-devel list is configured
to accept postings up to 100 kBytes; larger messages will be held up in a
moderation queue.  Attachments which would exceed this limit should
rather be uploaded to a bug tracker or pastebin site, and then only the
link to file be posted to the list.
-- 
Stefan Richter
-=====-===-- -=-- =---=
http://arcgraph.de/sr/

