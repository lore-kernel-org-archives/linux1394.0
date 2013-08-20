MIME-Version: 1.0
Date: Tue, 20 Aug 2013 13:45:08 +0200
Message-ID: <CAK6iBz-nJZz+P-TpfdpCZ-Fe1bU8LEK+x48ogBMGbSD9ibqFjw@mail.gmail.com>
Subject: Reallocation of iso resources in libraw1394
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Content-Type: multipart/alternative; boundary=047d7b5da25fc04bb804e45f9665
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--047d7b5da25fc04bb804e45f9665
Content-Type: text/plain; charset=ISO-8859-1

Hello all,

I stumbled a bit over the task how to safely reallocate isochronous
channels and bandwidth using libraw1394.

The code looks like this:

int main()
{
// allocate handle etc.
...

retval = raw1394_channel_modify(raw1394_handle,
channel, RAW1394_MODIFY_ALLOC);
retval =  raw1394_bandwidth_modify(raw1394_handle,
bandwidth, RAW1394_MODIFY_ALLOC);

raw1394_set_bus_reset_handler(busreset_handle,
bus_reset_handler);

raw1394_busreset_notify(busreset_handle,
RAW1394_NOTIFY_ON);

while (1) {
raw1394_loop_iterate(busreset_handle);
}

}

static int bus_reset_handler(raw1394handle_t handle,
unsigned int generation)
{
...
raw1394_channel_modify(handle,
channel, RAW1394_MODIFY_ALLOC);
raw1394_bandwidth_modify(handle,
bandwidth,RAW1394_MODIFY_ALLOC);
...
return 0;
}

The first question I have is will my bus_reset_handler called for every
single bus reset event on the bus? If not, will my bus_reset_handler called
for the last bus reset that occurred?

How can I cope with the possible race condition if a bus reset occurs while
executing bus_reset_handler? Is there s special return value for
raw1394_channel_modify() or raw1394_bandwidth_modify() that tells me that a
bus reset occurred while executing these functions? If so, I can just bail
out of bus_reset_handler() and realloc the resources in the next call of
bus_reset_handler().

Thanks in advance for your answers,

Stephan

--047d7b5da25fc04bb804e45f9665
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<div dir=3D"ltr"><div>Hello all,</div><div><br></div><div>I stumbled a bit =
over the task how to safely reallocate isochronous channels and bandwidth u=
sing libraw1394.</div><div><br></div><div>The code looks like this:</div><d=
iv>
<br></div><div>int main()</div><div>{</div><div><span class=3D"" style=3D"w=
hite-space:pre">	</span>// allocate handle etc.</div><div><span class=3D"" =
style=3D"white-space:pre">	</span>...</div><div><br></div><div><span class=
=3D"" style=3D"white-space:pre">	</span>retval =3D raw1394_channel_modify(r=
aw1394_handle,</div>
<div><span class=3D"" style=3D"white-space:pre">		</span>channel, RAW1394_M=
ODIFY_ALLOC);</div><div><span class=3D"" style=3D"white-space:pre">	</span>=
retval =3D =A0raw1394_bandwidth_modify(raw1394_handle,</div><div><span clas=
s=3D"" style=3D"white-space:pre">		</span>bandwidth, RAW1394_MODIFY_ALLOC);=
</div>
<div><br></div><div><span class=3D"" style=3D"white-space:pre">	</span>raw1=
394_set_bus_reset_handler(busreset_handle,</div><div><span class=3D"" style=
=3D"white-space:pre">		</span>bus_reset_handler);<span class=3D"" style=3D"=
white-space:pre">			</span></div>
<div><br></div><div><span class=3D"" style=3D"white-space:pre">	</span>raw1=
394_busreset_notify(busreset_handle,=A0</div><div><span class=3D"" style=3D=
"white-space:pre">		</span>RAW1394_NOTIFY_ON);</div><div><br></div><div><sp=
an class=3D"" style=3D"white-space:pre">	</span>while (1) {</div>
<div><span class=3D"" style=3D"white-space:pre">		</span>raw1394_loop_itera=
te(busreset_handle);</div><div><span class=3D"" style=3D"white-space:pre">	=
</span>}</div><div><br></div><div>}</div><div><br></div><div>static int bus=
_reset_handler(raw1394handle_t handle,</div>
<div><span class=3D"" style=3D"white-space:pre">	</span>unsigned int genera=
tion)</div><div>{</div><div><span class=3D"" style=3D"white-space:pre">	</s=
pan>...</div><div><span class=3D"" style=3D"white-space:pre">	</span>raw139=
4_channel_modify(handle,</div>
<div><span class=3D"" style=3D"white-space:pre">		</span>channel, RAW1394_M=
ODIFY_ALLOC);</div><div><span class=3D"" style=3D"white-space:pre">	</span>=
raw1394_bandwidth_modify(handle,</div><div><span class=3D"" style=3D"white-=
space:pre">		</span>bandwidth,RAW1394_MODIFY_ALLOC);</div>
<div><span class=3D"" style=3D"white-space:pre">	</span>...</div><div><span=
 class=3D"" style=3D"white-space:pre">	</span>return 0;</div><div>}</div><d=
iv><br></div><div>The first question I have is will my bus_reset_handler ca=
lled for every single bus reset event on the bus? If not, will my bus_reset=
_handler called for the last bus reset that occurred?</div>
<div><br></div><div>How can I cope with the possible race condition if a bu=
s reset occurs while executing bus_reset_handler? Is there s special return=
 value for raw1394_channel_modify() or raw1394_bandwidth_modify() that tell=
s me that a bus reset occurred while executing these functions? If so, I ca=
n just bail out of bus_reset_handler() and realloc the resources in the nex=
t call of bus_reset_handler().</div>
<div><br></div><div>Thanks in advance for your answers,</div><div><br></div=
><div>Stephan</div><div><br></div></div>

--047d7b5da25fc04bb804e45f9665--



