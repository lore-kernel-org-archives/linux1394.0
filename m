From: Ben Collins <bcollins@debian.org>
Subject: Re: Bug in amdtp write_fop.
Message-ID: <20021105154531.GO586@phunnypharm.org>
References: <002901c284dd$957f4520$2b7be792@ict.ru.ac.za>
Mime-Version: 1.0
In-Reply-To: <002901c284dd$957f4520$2b7be792@ict.ru.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov  5 07:46:13 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: John Shepherd <g99s2711@campus.ru.ac.za>
Cc: linux1394-devel@lists.sourceforge.net

>  for (i = 0; i < count; i += length) {
>           p = buffer_put_bytes(s->input, count, &length);

It gets assigned the first time around by the call to
buffer_put_bytes(). Each loop length changes.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



