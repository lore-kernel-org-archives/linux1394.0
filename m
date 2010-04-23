Message-ID: <4BD14BF9.4010202@s5r6.in-berlin.de>
Date: Fri, 23 Apr 2010 09:27:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394] Fixed stale reset data when driver doesn't
	send	bus reset
References: <1271953338-5014-1-git-send-email-phurley@charter.net>	<4BD09999.1030204@s5r6.in-berlin.de>
	<1271970662.3190.685.camel@thor>
	<4BD0C715.3080603@s5r6.in-berlin.de>
In-Reply-To: <4BD0C715.3080603@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Peter Hurley wrote:
>>>> +	if (reset.node_id != reset.local_node_id)
>>>> +		return 0;
>>>> +	
>>>> +	fwhandle->local_device = &fwhandle->devices[i];
>>>> +
>>>> +	if (fwhandle->generation != reset.generation) {
>>>> +		memcpy(&fwhandle->reset, &reset, sizeof(reset));
>>>> +		return fwhandle->bus_reset_handler(handle, reset.generation);
>>>> +	}
>>>> +
>>>>  	return 0;
>>>>  }
>>>>
>>> And what happens if the client is not permitted to access the local
>>> node's /dev/fw?
[...]
> I was about to ask whether you put the bus_reset_handler invocation
> there to make sure that it is called exactly once during a
> handle-inotify run...  But now I'm seeing that handle_device_event::case
> FW_CDEV_EVENT_BUS_RESET contains the same early return if node != local
> node...  Hmm, what's up with that?  A big overlooked bug from times when
> differentiated device file permissions hadn't yet been put into practice?

Yes, seems to be something that should have been changed in conjunction
with libraw1394.git commit a59532c835c2a0c403059e4dbb8a6eb6e6bce516.
-- 
Stefan Richter
-=====-==-=- -=-- =-===
http://arcgraph.de/sr/



