Message-ID: <3DC8D6AF.2000008@t.quake.net>
From: Mike Park <sf415@t.quake.net>
MIME-Version: 1.0
Subject: Re: Bug in amdtp write_fop.  
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov  6 00:56:41 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Actually, there is a bug in this code.  The buffer_put_bytes call should 
have count - i and not count as the second parameter.

Without this fix data can be copied into the buffer multiple times, 
incorrectly.

Mike

Fixed code below:

for (i = 0; i < count; i += length) {
            p = buffer_put_bytes(s->input, count - i, &length);
            copy_from_user(p, buffer + i, length);
            if (s->input->length < s->input->size)
                 continue;




