shader_type canvas_item;

uniform vec2 offset = vec2(0,0);
uniform vec2 zoom = vec2(0.25,0.25);
uniform float a = 1.0;
uniform float b = 1.0;
uniform float c = 1.0;
uniform float d = 2.0;
uniform float e = 1.0;
uniform int Rq = 0;
uniform int Gq = 1;
uniform int Bq = 2;
varying vec2 uv;

vec2 f(vec2 z) {
	return vec2(a*pow(z.x,2) - b*pow(z.y,2) + c*uv.x,d * z.x * z.y + e*uv.y);
}

vec2 v(vec2 z) {
	return f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(
		f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(
			f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(
				f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(
					f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(
						f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(
							z
						)))))))))))))))))
					)))))))))))))))))))
				)))))))))))))))))))))
			)))))))))))))))))))))))
		)))))))))))))))))))))))))
	))))))))))))))))))))))));
}

float D(vec2 z) {
	return pow(z.x,2) + pow(z.y,2);
}

float C(int q) {
	if (q == 0) {
		return v(uv).x;
	} else if (q == 1) {
		return v(uv).y;
	} else if (q == 2) {
		return pow(v(uv).x,2) + pow(v(uv).y,2);
	} else if (q == 3) {
		return 0.0;
	} else if (q == 4) {
		return 0.5;
	} else if (q == 5) {
		return 1.0;
	} else if (q == 6) {
		return (v(uv).x + v(uv).y) / 2.0;
	}
}

void fragment() {
	uv = (UV - 0.5) / zoom + offset;
	float red = C(Rq);
	float green = C(Gq);
	float blue = C(Bq);
	COLOR = vec4(red,green,blue,1);
}